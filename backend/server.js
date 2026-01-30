const express = require('express');

const mysql = require('mysql2');
const cors = require('cors');
const ldap = require('ldapjs');
const app = express();
const { Change, Attribute } = require('ldapjs');

require('dotenv').config();
app.use(cors({
  origin: "http://localhost:3000",
  methods: ["GET", "POST", "PATCH", "DELETE"],
  allowedHeaders: ["Content-Type", "Authorization"],
  credentials: true
}));

app.use(express.json());


const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',         // root existant
  password: '',         // vide si pas de mot de passe root
  database: 'payment_gateway_transaction',
  port: 3306
});

db.connect(err => {
  if (err) {
    console.error('Erreur de connexion à MySQL :', err);
  } else {
    console.log('Connexion MySQL OK !');
  }
});





app.post('/login', (req, res) => {
  const { email, password } = req.body;

  if (!email || !password) {
    return res.status(400).json({ message: 'Email et mot de passe requis.' });
  }

  const sql = 'SELECT id, name, role, password, isBlocked, isValidated FROM users WHERE email = ?';
  db.query(sql, [email], async (err, results) => {
    if (err) {
      console.error('Erreur MySQL :', err);
      return res.status(500).json({ message: 'Erreur serveur MySQL.' });
    }

    if (results.length === 0) {
      return res.status(404).json({ message: 'Utilisateur non trouvé.' });
    }

    const user = results[0];

    // Vérifie le mot de passe avec bcrypt
    const isPasswordValid = await bcrypt.compare(password, user.password);
    if (!isPasswordValid) {
      return res.status(401).json({ message: 'Email ou mot de passe incorrect.' });
    }

    // Vérifie si l'utilisateur est un admin non validé
    if (user.role === 'admin' && !user.isValidated) {
      return res.status(403).json({ message: 'Votre compte admin doit être validé par un administrateur principal.' });
    }

    // Vérifie si l'utilisateur est bloqué
    if (user.isBlocked === 1) {
      return res.status(403).json({ message: 'Votre compte est bloqué. Veuillez contacter un administrateur.' });
    }

    // Générer un token JWT
    const token = jwt.sign(
      { id: user.id, email },
      process.env.JWT_SECRET || 'votre_clé_secrète',
      { expiresIn: '1h' }
    );

    return res.status(200).json({
      message: 'Connexion réussie',
      token,
      userId: user.id,
      name: user.name,
      email,
      role: user.role
    });
  });
});






require('dotenv').config();
const jwt = require('jsonwebtoken');




app.get('/auto-login', (req, res) => {
  const token = req.query.token;
  const SECRET_KEY = process.env.JWT_SECRET || 'votre_clé_secrète';

  if (!token) {
    return res.status(400).json({ message: 'Token manquant.' });
  }

  try {
    const decoded = jwt.verify(token, SECRET_KEY);
    const { id, email } = decoded;

    const sql = 'SELECT id, name, role FROM users WHERE id = ? AND email = ?';

    db.query(sql, [id, email], (err, results) => {
      if (err) return res.status(500).json({ message: 'Erreur serveur.' });
      if (results.length === 0) return res.status(404).json({ message: 'Utilisateur introuvable.' });

      const user = results[0];

      return res.status(200).json({
        message: 'Connexion automatique réussie',
        userId: user.id,
        name: user.name,
        uid: email,
        role: user.role,
      });
    });
  } catch (err) {
    console.error('Erreur JWT :', err.message);
    return res.status(401).json({ message: 'Token invalide ou expiré.' });
  }
});




const bcrypt = require('bcrypt');
const { v4: uuidv4 } = require('uuid');




app.post('/signup', async (req, res) => {
  const { email, password, name, role } = req.body;

  if (!email || !password || !name || !role) {
    return res.status(400).json({ message: 'Champs requis manquants.' });
  }

  try {
    const hashedPassword = await bcrypt.hash(password, 10);
    const isValidated = role === 'admin' ? 0 : 1; // Admin en attente de validation
    const uid = uuidv4();

    const sql = 'INSERT INTO users (uid, email, password, name, role, isValidated) VALUES (?, ?, ?, ?, ?, ?)';
    const values = [uid, email, hashedPassword, name, role, isValidated];

    db.query(sql, values, (err, result) => {
      if (err) {
        console.error('Erreur SQL :', err);
        return res.status(500).json({ message: 'Échec inscription MySQL.' });
      }

      if (role === 'admin') {
        return res.status(200).json({
          message: "Inscription réussie. Votre compte admin est en attente de validation par l'administrateur principal.",
          uid
        });
      }

      return res.status(200).json({
        message: 'Inscription réussie MySQL',
        uid
      });
    });
  } catch (err) {
    console.error('Erreur :', err);
    return res.status(500).json({ message: 'Erreur serveur.' });
  }
});




app.post('/update-phone', (req, res) => {
  const { userId, phoneNumber } = req.body;

  if (!userId) {
    return res.status(400).json({ message: 'ID utilisateur requis' });
  }

  const sql = `
  INSERT INTO users (uid, phoneNumber)
  VALUES (?, ?)
  ON DUPLICATE KEY UPDATE phoneNumber = VALUES(phoneNumber)
`;

db.query(sql, [userId, phoneNumber], (err, result) => {
  if (err) {
    console.error('Erreur SQL insert/update phone:', err);
    return res.status(500).json({ message: 'Erreur serveur SQL' });
  }

  res.status(200).json({ message: 'Numéro inséré ou mis à jour avec succès' });
});
});


app.post('/reset-password', async (req, res) => {
  const { email, newPassword } = req.body;

  if (!email || !newPassword) {
    return res.status(400).json({ message: 'Email et nouveau mot de passe requis.' });
  }

  try {
    const hashedPassword = await bcrypt.hash(newPassword, 10);

    const sql = 'UPDATE users SET password = ? WHERE email = ?';
    db.query(sql, [hashedPassword, email], (err, result) => {
      if (err) {
        console.error('Erreur SQL:', err);
        return res.status(500).json({ message: 'Erreur SQL lors de la mise à jour.' });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({ message: 'Utilisateur introuvable dans MySQL.' });
      }

      logUserAction(email, 'password_reset', 'Mot de passe changé');

      return res.status(200).json({ message: 'Mot de passe réinitialisé avec succès.' });
    });
  } catch (error) {
    console.error('Erreur hachage:', error);
    return res.status(500).json({ message: 'Erreur interne serveur.' });
  }
});

app.get('/transactions', (req, res) => {
  const sql = `
    SELECT 
      transaction_id AS TRANSACTION_ID,
      transaction_id_back_end AS TRANSACTION_ID_BACK_END,
      customer_id AS CUSTOMER_ID,
      channel_name AS CHANNEL_NAME,
      customer_input AS CUSTOMER_INPUT,
      type AS TYPE,
      total_amount_be AS TOTAL_AMOUNT_BE,
      total_amount_smt AS TOTAL_AMOUNT_SMT,
      status AS STATUS,
      promo AS PROMO,
      smt_order_number AS SMT_ORDER_NUMBER,
      smt_order_status AS SMT_ORDER_STATUS,
      smt_approval_code AS SMT_APPROVAL_CODE,
      smt_error_code AS SMT_ERROR_CODE,
      smt_deposited_amount AS SMT_DEPOSITED_AMOUNT,
      smt_order_date AS SMT_ORDER_DATE,
      no_of_retry AS NO_OF_RETRY,
      create_date AS CREATE_DATE,
      update_date AS UPDATE_DATE
    FROM transactions
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error('Erreur SQL transactions :', err);
      return res.status(500).json({ message: 'Erreur de récupération des transactions' });
    }

    res.status(200).json(results);
  });
});

app.get('/transactions/:transactionId', (req, res) => {
  const transactionId = req.params.transactionId;
  const sql = `
    SELECT 
      transaction_id AS TRANSACTION_ID,
      transaction_id_back_end AS TRANSACTION_ID_BACK_END,
      customer_id AS CUSTOMER_ID,
      channel_name AS CHANNEL_NAME,
      customer_input AS CUSTOMER_INPUT,
      type AS TYPE,
      total_amount_be AS TOTAL_AMOUNT_BE,
      total_amount_smt AS TOTAL_AMOUNT_SMT,
      status AS STATUS,
      promo AS PROMO,
      smt_order_number AS SMT_ORDER_NUMBER,
      smt_order_status AS SMT_ORDER_STATUS,
      smt_approval_code AS SMT_APPROVAL_CODE,
      smt_error_code AS SMT_ERROR_CODE,
      smt_deposited_amount AS SMT_DEPOSITED_AMOUNT,
      smt_order_date AS SMT_ORDER_DATE,
      no_of_retry AS NO_OF_RETRY,
      create_date AS CREATE_DATE,
      update_date AS UPDATE_DATE
    FROM transactions
    WHERE transaction_id = ?
  `;

  db.query(sql, [transactionId], (err, results) => {
    if (err) {
      console.error('Erreur SQL transaction:', err);
      return res.status(500).json({ message: 'Erreur lors de la récupération de la transaction' });
    }
    if (results.length === 0) {
      return res.status(404).json({ message: 'Transaction non trouvée' });
    }
    res.status(200).json(results[0]);
  });
});
app.get('/api/users', (req, res) => {
  const sql = `
    SELECT id, email, name, role, created_at, isBlocked, isValidated
    FROM users
    WHERE (role = 'admin' AND isValidated = 1) OR role = 'visitor'
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error('Erreur MySQL :', err);
      return res.status(500).json({ message: 'Erreur serveur.' });
    }
    res.json(results);
  });
});

app.patch('/api/users/:id/role', (req, res) => {
  const { id } = req.params;
  const { role } = req.body;

  if (!['admin', 'visitor'].includes(role)) {
    return res.status(400).json({ message: 'Rôle invalide' });
  }

  const sql = 'UPDATE users SET role = ? WHERE id = ?';
  db.query(sql, [role, id], (err, result) => {
    if (err) {
      console.error('Erreur MySQL:', err);
      return res.status(500).json({ message: 'Erreur serveur' });
    }
    res.json({ message: 'Rôle mis à jour' });
  });
});
app.patch('/api/users/:id/block', (req, res) => {
  const userId = req.params.id;
  const { isBlocked } = req.body;

  const sql = 'UPDATE users SET isBlocked = ? WHERE id = ?';
  db.query(sql, [isBlocked ? 1 : 0, userId], (err, result) => {
    if (err) {
      console.error('Erreur MySQL:', err);
      return res.status(500).json({ message: 'Erreur serveur lors de la mise à jour du statut.' });
    }

    res.status(200).json({ message: `Utilisateur ${isBlocked ? 'bloqué' : 'débloqué'} avec succès.` });
  });
});



app.get('/api/admins/pending', (req, res) => {
  const sql = `SELECT id, email, name, role, created_at FROM users WHERE role = 'admin' AND isValidated = 0`;

  db.query(sql, (err, results) => {
    if (err) {
      console.error('Erreur MySQL :', err);
      return res.status(500).json({ message: 'Erreur serveur.' });
    }
    res.json(results);
  });
});



app.patch('/api/admins/:id/validate', (req, res) => {
  const adminId = req.params.id;
  const jwt = require('jsonwebtoken');
  const SECRET_KEY = 'votre_clé_secrète'; 
  db.query('UPDATE users SET isValidated = 1 WHERE id = ?', [adminId], (err) => {
    if (err) {
      console.error('Erreur lors de la mise à jour du statut :', err);
      return res.status(500).json({ message: 'Erreur de mise à jour' });
    }

db.query('SELECT id, email, name FROM users WHERE id = ?', [adminId], (err, results) => {
  if (err) {
    console.error('Erreur lors de la récupération des infos admin :', err);
    return res.status(500).json({ message: 'Erreur de récupération' });
  }

  const admin = results[0];
  if (!admin) return res.status(404).json({ message: 'Admin non trouvé' });

  const token = jwt.sign({ id: admin.id, email: admin.email }, SECRET_KEY, { expiresIn: '15m' });

  const dynamicLoginLink = `http://localhost:3000/auto-login?token=${token}`;


      const nodemailer = require('nodemailer');
      const transporter = nodemailer.createTransport({
        service: 'gmail',
        auth: {
          user: 'mouradmissaoui76@gmail.com',
          pass: 'hgrq uqtz wntw ddai', 
        },
      });

      const mailOptions = {
        from: 'mouradmissaoui76@gmail.com',
        to: admin.email,
        subject: 'Validation de votre compte admin',
        html: `
          <div style="
            font-family: 'Segoe UI', Arial, sans-serif;
            max-width: 600px;
            margin: auto;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            padding: 30px;
            border: 1px solid #ddd;
          ">
            <div style="text-align: center; margin-bottom: 20px;">
              <img src="cid:logoOoredoo" alt="Logo Ooredoo" style="width: 150px;" />
            </div>
            <h2 style="color: #e60000; text-align: center;">Bienvenue ${admin.name} !</h2>
            <p style="font-size: 16px; line-height: 1.6; color: #333;">
              Votre compte administrateur a été <strong style="color: green;">validé avec succès</strong>.
            </p>
            <p style="font-size: 16px; line-height: 1.6; color: #333;">
              Cliquez ci-dessous pour accéder à la plateforme Ooredoo avec votre compte.
            </p>
            <div style="text-align: center; margin: 30px 0;">
              <a href="${dynamicLoginLink}" style="
                background-color: #e60000;
                color: white;
                text-decoration: none;
                padding: 12px 25px;
                border-radius: 6px;
                font-weight: bold;
                display: inline-block;
              ">Se connecter</a>
            </div>
            <p style="font-size: 14px; color: #666;">
              Cordialement,<br/>
              <strong>L’équipe Ooredoo</strong>
            </p>
            <hr style="margin: 40px 0; border: none; border-top: 1px solid #eee;" />
            <p style="font-size: 12px; text-align: center; color: #999;">
              Cet e-mail a été généré automatiquement. Merci de ne pas y répondre.
            </p>
          </div>
        `,
        attachments: [
          {
            filename: 'logoOoredoo.png',
            path: './logoOoredoo.png',
            cid: 'logoOoredoo',
          },
        ],
      };
      
      
      
      transporter.sendMail(mailOptions, (error, info) => {
        if (error) {
          console.error('Erreur lors de l’envoi de l’email :', error);
          return res.status(500).json({ message: 'Email non envoyé' });
        }
        res.status(200).json({ message: 'Admin validé et email envoyé ✅' });
      });
    });
  });
});






app.delete('/api/admins/:id', (req, res) => {
  const adminId = req.params.id;

  const sql = `DELETE FROM users WHERE id = ?`;

  db.query(sql, [adminId], (err, result) => {
    if (err) {
      console.error('Erreur MySQL :', err);
      return res.status(500).json({ message: 'Erreur serveur.' });
    }
    res.json({ message: 'Admin supprimé avec succès.' });
  });
});

function logUserAction(email, action, details = '') {
  const sql = 'INSERT INTO user_logs (user_email, action, details) VALUES (?, ?, ?)';
  db.query(sql, [email, action, details], (err, result) => {
    if (err) {
      console.error(`Erreur lors de l'enregistrement du log:`, err);
    }
  });
}
app.post('/log-action', (req, res) => {
  const { email, action, details } = req.body;
  const sql = 'INSERT INTO user_logs (user_email, action, details) VALUES (?, ?, ?)';
  db.query(sql, [email, action, details], (err) => {
    if (err) {
      console.error('Erreur log action:', err);
      return res.status(500).json({ message: 'Erreur lors de l’enregistrement du log' });
    }
    res.status(200).json({ message: 'Action enregistrée' });
  });
});


app.get('/api/user-logs/:email', (req, res) => {
  const email = req.params.email;

  const sql = `
    SELECT id, user_email AS email, action, details, timestamp
    FROM user_logs
    WHERE user_email = ?
    ORDER BY timestamp DESC
  `;

  db.query(sql, [email], (err, results) => {
    if (err) {
      console.error('Erreur récupération logs:', err);
      return res.status(500).json({ message: 'Erreur serveur lors de la récupération des logs.' });
    }
    res.json(results);
  });
});

app.get('/api/stats/daily-activity', (req, res) => {
  const sql = `
    SELECT 
      DATE_FORMAT(timestamp, '%W') AS day,
      COUNT(*) AS actions
    FROM user_logs
    GROUP BY day
    ORDER BY FIELD(day, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error('Erreur récupération stats :', err);
      return res.status(500).json({ error: 'Erreur serveur' });
    }
    res.json(results);
  });
});
app.get('/api/logs/day/:day', (req, res) => {
  const frenchToEnglishDays = {
    'Lundi': 'Monday',
    'Mardi': 'Tuesday',
    'Mercredi': 'Wednesday',
    'Jeudi': 'Thursday',
    'Vendredi': 'Friday',
    'Samedi': 'Saturday',
    'Dimanche': 'Sunday'
  };

  const dayFr = req.params.day;
  const dayEn = frenchToEnglishDays[dayFr];

  if (!dayEn) {
    return res.status(400).json({ error: 'Jour invalide' });
  }

  const sql = `
    SELECT * FROM user_logs
    WHERE DAYNAME(timestamp) = ?
  `;

  db.query(sql, [dayEn], (err, results) => {
    if (err) {
      console.error("Erreur SQL :", err);
      return res.status(500).json({ error: 'Erreur serveur' });
    }
    res.json(results);
  });
});
app.get('/api/stats/daily-transactions', (req, res) => {
  const sql = `
    SELECT DATE(create_date) AS day, COUNT(*) AS transactions
    FROM transactions
    WHERE create_date IS NOT NULL
    GROUP BY day
    ORDER BY day ASC
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error('Erreur SQL :', err);
      return res.status(500).json({ error: 'Erreur serveur' });
    }

    res.json(results);
  });
});

app.get('/api/stats/transactions-by-type', (req, res) => {
  const sql = `
    SELECT type, COUNT(*) AS transactions
    FROM transactions
    WHERE create_date IS NOT NULL
    GROUP BY type
    ORDER BY transactions DESC
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error("Erreur SQL :", err);
      return res.status(500).json({ error: 'Erreur serveur' });
    }
    res.json(results);
  });
});

const PORT = 5000;
app.listen(PORT, "0.0.0.0", () => {
  console.log(`Serveur backend lancé sur http://0.0.0.0:${PORT}`);
});
