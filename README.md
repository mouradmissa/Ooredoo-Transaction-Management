<div align="center">



<h1 style="color:#e60000;">📊 Ooredoo Transaction Management</h1>



<p style="font-size:16px;">

Application web complète de <b>gestion des transactions</b> pour Ooredoo, basée sur une architecture moderne

<b>React – Node.js – SQL</b>.

</p>



<img src="https://img.shields.io/badge/Frontend-React-blue?style=for-the-badge"/>

<img src="https://img.shields.io/badge/Backend-Node.js-green?style=for-the-badge"/>

<img src="https://img.shields.io/badge/Database-SQL-orange?style=for-the-badge"/>

<img src="https://img.shields.io/badge/Status-Production--Ready-success?style=for-the-badge"/>



</div>



---



\## 📌 1. Présentation générale



\*\*Ooredoo Transaction Management\*\* est une application web conçue pour :

\- Centraliser la gestion des transactions financières

\- Assurer le suivi et la traçabilité des paiements

\- Offrir une interface fiable et sécurisée

\- Simplifier le travail des administrateurs



---



\## 🏛️ 2. Architecture globale



L’application repose sur une architecture \*\*client / serveur\*\* :



\- \*\*Frontend\*\* : application React pour l’interface utilisateur

\- \*\*Backend\*\* : API REST Node.js / Express

\- \*\*Base de données\*\* : SQL pour le stockage des transactions



gestion\_transaction/

├── backend/ # API Node.js (Express)

├── frentend/ # Interface utilisateur React

└── base\_donnes/

└── payment\_gateway\_transaction.sql





---



\## ⚙️ 3. Technologies utilisées



\### 🔹 Frontend

\- React.js

\- HTML5

\- CSS3

\- JavaScript



\### 🔹 Backend

\- Node.js

\- Express.js



\### 🔹 Base de données

\- SQL (MySQL ou compatible)



---



\## 🛠️ 4. Installation du projet



\### 📌 Prérequis système

\- Node.js (version 16 ou supérieure)

\- npm ou yarn

\- Serveur SQL (MySQL recommandé)

\- Git



---



\### 🚀 4.1 Cloner le projet

```bash

git clone https://github.com/mouradmissa/Ooredoo-Transaction-Management.git

cd Ooredoo-Transaction-Management




▶️ 4.2 Lancer le Backend

cd backend

npm install
node server.js

npm start





📍 Par défaut, l’API démarre sur http://0.0.0.0:5000



▶️ 4.3 Lancer le Frontend

cd frentend

npm install

npm start





📍 L’application React démarre sur http://localhost:3001


🗄️ 4.4 Configuration de la base de données



Ouvrir votre SGBD (MySQL)



Créer une base de données



Importer le fichier :



base\_donnes/payment\_gateway\_transaction.sql

