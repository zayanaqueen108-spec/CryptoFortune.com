<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CryptoFortune - Plateforme sécurisée d'échanges crypto</title>
    <style>
        :root {
            --primary: #2a71d5;
            --secondary: #ff6b6b;
            --dark: #1e293b;
            --light: #f8fafc;
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f1f5f9;
            color: var(--dark);
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        
        /* Header styles */
        header {
            background-color: white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
        }
        
        .logo {
            font-size: 24px;
            font-weight: 700;
            color: var(--primary);
            display: flex;
            align-items: center;
        }
        
        .logo span {
            color: var(--secondary);
        }
        
        nav ul {
            display: flex;
            list-style: none;
        }
        
        nav ul li {
            margin-left: 30px;
        }
        
        nav ul li a {
            text-decoration: none;
            color: var(--dark);
            font-weight: 500;
            transition: color 0.3s;
        }
        
        nav ul li a:hover {
            color: var(--primary);
        }
        
        .auth-buttons {
            display: flex;
            align-items: center;
        }
        
        .btn {
            padding: 10px 20px;
            border-radius: 5px;
            border: none;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .btn-login {
            background-color: transparent;
            color: var(--primary);
            margin-right: 10px;
        }
        
        .btn-register {
            background-color: var(--primary);
            color: white;
        }
        
        .btn:hover {
            opacity: 0.9;
            transform: translateY(-2px);
        }
        
        /* Hero section */
        .hero {
            padding: 80px 0;
            background: linear-gradient(135deg, #2a71d5 0%, #1e4cad 100%);
            color: white;
            text-align: center;
        }
        
        .hero h1 {
            font-size: 48px;
            margin-bottom: 20px;
        }
        
        .hero p {
            font-size: 20px;
            max-width: 700px;
            margin: 0 auto 30px;
            opacity: 0.9;
        }
        
        .hero-buttons {
            display: flex;
            justify-content: center;
            gap: 15px;
        }
        
        .btn-primary {
            background-color: white;
            color: var(--primary);
        }
        
        .btn-outline {
            background-color: transparent;
            border: 2px solid white;
            color: white;
        }
        
        /* Features section */
        .features {
            padding: 80px 0;
            background-color: white;
        }
        
        .section-title {
            text-align: center;
            margin-bottom: 50px;
        }
        
        .section-title h2 {
            font-size: 36px;
            color: var(--dark);
            margin-bottom: 15px;
        }
        
        .section-title p {
            color: #64748b;
            max-width: 600px;
            margin: 0 auto;
        }
        
        .features-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
        }
        
        .feature-card {
            background-color: #f8fafc;
            border-radius: 10px;
            padding: 30px;
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        
        .feature-icon {
            width: 70px;
            height: 70px;
            background-color: var(--primary);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            margin: 0 auto 20px;
        }
        
        .feature-card h3 {
            margin-bottom: 15px;
            font-size: 22px;
        }
        
        /* How it works section */
        .how-it-works {
            padding: 80px 0;
            background-color: #f1f5f9;
        }
        
        .steps {
            display: flex;
            justify-content: space-between;
            max-width: 900px;
            margin: 0 auto;
        }
        
        .step {
            text-align: center;
            flex: 1;
            position: relative;
        }
        
        .step:not(:last-child):after {
            content: '';
            position: absolute;
            top: 40px;
            right: -50px;
            width: 100px;
            height: 2px;
            background-color: var(--primary);
        }
        
        .step-number {
            width: 80px;
            height: 80px;
            background-color: var(--primary);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            font-weight: 700;
            margin: 0 auto 20px;
        }
        
        /* Crypto section */
        .crypto-section {
            padding: 80px 0;
            background-color: white;
        }
        
        .crypto-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }
        
        .crypto-card {
            background-color: #f8fafc;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }
        
        .crypto-icon {
            font-size: 40px;
            margin-bottom: 15px;
        }
        
        .crypto-price {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 10px;
        }
        
        .crypto-change {
            font-size: 14px;
            padding: 5px 10px;
            border-radius: 20px;
            display: inline-block;
        }
        
        .positive {
            background-color: #10b98120;
            color: #10b981;
        }
        
        .negative {
            background-color: #ef444420;
            color: #ef4444;
        }
        
        /* Testimonials */
        .testimonials {
            padding: 80px 0;
            background-color: #f1f5f9;
        }
        
        .testimonial-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
        }
        
        .testimonial-card {
            background-color: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }
        
        .testimonial-text {
            font-style: italic;
            margin-bottom: 20px;
            color: #64748b;
        }
        
        .testimonial-author {
            display: flex;
            align-items: center;
        }
        
        .author-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background-color: #e2e8f0;
            margin-right: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            color: var(--primary);
        }
        
        /* Footer */
        footer {
            background-color: var(--dark);
            color: white;
            padding: 60px 0 30px;
        }
        
        .footer-content {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 40px;
            margin-bottom: 40px;
        }
        
        .footer-column h3 {
            font-size: 18px;
            margin-bottom: 20px;
            color: #e2e8f0;
        }
        
        .footer-column ul {
            list-style: none;
        }
        
        .footer-column ul li {
            margin-bottom: 10px;
        }
        
        .footer-column ul li a {
            color: #94a3b8;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .footer-column ul li a:hover {
            color: white;
        }
        
        .copyright {
            text-align: center;
            padding-top: 30px;
            border-top: 1px solid #334155;
            color: #94a3b8;
        }
        
        /* Modal styles */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }
        
        .modal-content {
            background-color: white;
            border-radius: 10px;
            width: 100%;
            max-width: 400px;
            padding: 30px;
            position: relative;
        }
        
        .close-modal {
            position: absolute;
            top: 15px;
            right: 15px;
            font-size: 24px;
            cursor: pointer;
            color: #64748b;
        }
        
        .modal-title {
            text-align: center;
            margin-bottom: 20px;
            font-size: 24px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
        }
        
        .form-group input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #cbd5e1;
            border-radius: 5px;
            font-size: 16px;
        }
        
        .form-submit {
            width: 100%;
            padding: 12px;
            background-color: var(--primary);
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 10px;
        }
        
        .form-footer {
            text-align: center;
            margin-top: 20px;
            color: #64748b;
        }
        
        .form-footer a {
            color: var(--primary);
            text-decoration: none;
        }
        
        /* Dashboard styles (after login) */
        .dashboard {
            display: none;
            padding: 40px 0;
        }
        
        .dashboard-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .welcome-message h2 {
            font-size: 28px;
            margin-bottom: 5px;
        }
        
        .balance-card {
            background: linear-gradient(135deg, #2a71d5 0%, #1e4cad 100%);
            color: white;
            border-radius: 10px;
            padding: 30px;
            margin-bottom: 30px;
        }
        
        .balance-title {
            font-size: 16px;
            opacity: 0.8;
            margin-bottom: 10px;
        }
        
        .balance-amount {
            font-size: 36px;
            font-weight: 700;
            margin-bottom: 20px;
        }
        
        .balance-actions {
            display: flex;
            gap: 15px;
        }
        
        .dashboard-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 30px;
        }
        
        .transaction-history {
            background-color: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }
        
        .transaction-history h3 {
            margin-bottom: 20px;
            font-size: 20px;
        }
        
        .transaction-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .transaction-table th,
        .transaction-table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #e2e8f0;
        }
        
        .transaction-table th {
            font-weight: 600;
            color: #64748b;
        }
        
        .status {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .status-completed {
            background-color: #10b98120;
            color: #10b981;
        }
        
        .status-pending {
            background-color: #f59e0b20;
            color: #f59e0b;
        }
        
        .quick-actions {
            background-color: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }
        
        .quick-actions h3 {
            margin-bottom: 20px;
            font-size: 20px;
        }
        
        .action-buttons {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
        }
        
        .action-btn {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .action-btn:hover {
            background-color: var(--primary);
            color: white;
            transform: translateY(-3px);
        }
        
        .action-icon {
            font-size: 24px;
            margin-bottom: 10px;
        }
        
        /* Responsive styles */
        @media (max-width: 992px) {
            .features-grid,
            .testimonial-grid,
            .crypto-grid,
            .footer-content {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .dashboard-grid {
                grid-template-columns: 1fr;
            }
        }
        
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
            }
            
            nav ul {
                margin: 20px 0;
            }
            
            .hero h1 {
                font-size: 36px;
            }
            
            .steps {
                flex-direction: column;
                gap: 40px;
            }
            
            .step:not(:last-child):after {
                display: none;
            }
            
            .features-grid,
            .testimonial-grid,
            .crypto-grid,
            .footer-content {
                grid-template-columns: 1fr;
            }
            
            .action-buttons {
                grid-template-columns: repeat(4, 1fr);
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header>
        <div class="container">
            <div class="header-content">
                <div class="logo">
                    Crypto<span>Fortune</span>.io
                </div>
                <nav>
                    <ul>
                        <li><a href="#" class="active">Accueil</a></li>
                        <li><a href="#">Marché</a></li>
                        <li><a href="#">Transactions</a></li>
                        <li><a href="#">À propos</a></li>
                        <li><a href="#">Support</a></li>
                    </ul>
                </nav>
                <div class="auth-buttons">
                    <button class="btn btn-login" id="loginBtn">Connexion</button>
                    <button class="btn btn-register" id="registerBtn">Inscription</button>
                </div>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <h1>Plateforme sécurisée d'échanges cryptos</h1>
            <p>Tradez, investissez et gérez vos actifs numériques en toute confiance avec notre plateforme sécurisée et intuitive.</p>
            <div class="hero-buttons">
                <button class="btn btn-primary">Commencer maintenant</button>
                <button class="btn btn-outline">En savoir plus</button>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="container">
            <div class="section-title">
                <h2>Pourquoi choisir CryptoFortune?</h2>
                <p>Nous offrons une expérience utilisateur exceptionnelle avec des fonctionnalités de pointe pour vos transactions cryptos.</p>
            </div>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">🔒</div>
                    <h3>Sécurité de niveau bancaire</h3>
                    <p>Vos actifs sont protégés par une technologie de cryptage de pointe et des protocoles de sécurité avancés.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">💱</div>
                    <h3>Transactions rapides</h3>
                    <p>Effectuez des transactions en temps réel avec des frais minimes et une confirmation rapide.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">📊</div>
                    <h3>Analyses avancées</h3>
                    <p>Accédez à des outils d'analyse puissants pour prendre des décisions d'investissement éclairées.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- How it works section -->
    <section class="how-it-works">
        <div class="container">
            <div class="section-title">
                <h2>Comment ça marche</h2>
                <p>Commencez à trader en seulement 3 étapes simples</p>
            </div>
            <div class="steps">
                <div class="step">
                    <div class="step-number">1</div>
                    <h3>Créez un compte</h3>
                    <p>Inscrivez-vous en quelques minutes avec une vérification simplifiée.</p>
                </div>
                <div class="step">
                    <div class="step-number">2</div>
                    <h3>Déposez des fonds</h3>
                    <p>Ajoutez des cryptos à votre portefeuille via différentes méthodes.</p>
                </div>
                <div class="step">
                    <div class="step-number">3</div>
                    <h3>Commencez à trader</h3>
                    <p>Tradez, investissez et gérez vos actifs en toute simplicité.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Crypto section -->
    <section class="crypto-section">
        <div class="container">
            <div class="section-title">
                <h2>Principales cryptomonnaies</h2>
                <p>Suivez les cours des principales cryptomonnaies en temps réel</p>
            </div>
            <div class="crypto-grid">
                <div class="crypto-card">
                    <div class="crypto-icon">₿</div>
                    <h3>Bitcoin</h3>
                    <div class="crypto-price">$42,137.50</div>
                    <div class="crypto-change positive">+2.5%</div>
                </div>
                <div class="crypto-card">
                    <div class="crypto-icon">Ξ</div>
                    <h3>Ethereum</h3>
                    <div class="crypto-price">$2,245.80</div>
                    <div class="crypto-change positive">+1.8%</div>
                </div>
                <div class="crypto-card">
                    <div class="crypto-icon">Ɖ</div>
                    <h3>Dogecoin</h3>
                    <div class="crypto-price">$0.078</div>
                    <div class="crypto-change negative">-0.5%</div>
                </div>
                <div class="crypto-card">
                    <div class="crypto-icon">Ł</div>
                    <h3>Litecoin</h3>
                    <div class="crypto-price">$68.92</div>
                    <div class="crypto-change positive">+0.7%</div>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials -->
    <section class="testimonials">
        <div class="container">
            <div class="section-title">
                <h2>Ce que disent nos utilisateurs</h2>
                <p>Découvrez les expériences de nos utilisateurs satisfaits</p>
            </div>
            <div class="testimonial-grid">
                <div class="testimonial-card">
                    <div class="testimonial-text">
                        "J'utilise CryptoFortune depuis 6 mois et je suis impressionné par la simplicité et la sécurité de la plateforme. Les transactions sont rapides et les frais très raisonnables."
                    </div>
                    <div class="testimonial-author">
                        <div class="author-avatar">M</div>
                        <div>
                            <h4>Martin L.</h4>
                            <p>Investisseur depuis 2020</p>
                        </div>
                    </div>
                </div>
                <div class="testimonial-card">
                    <div class="testimonial-text">
                        "L'interface intuitive et les outils d'analyse m'ont permis de prendre de meilleures décisions d'investissement. Je recommande vivement!"
                    </div>
                    <div class="testimonial-author">
                        <div class="author-avatar">S</div>
                        <div>
                            <h4>Sophie D.</h4>
                            <p>Trader quotidien</p>
                        </div>
                    </div>
                </div>
                <div class="testimonial-card">
                    <div class="testimonial-text">
                        "La sécurité est primordiale pour moi et CryptoFortune offre exactement ce dont j'ai besoin. Le support client est également très réactif."
                    </div>
                    <div class="testimonial-author">
                        <div class="author-avatar">T</div>
                        <div>
                            <h4>Thomas P.</h4>
                            <p>Utilisateur depuis 2021</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-column">
                    <h3>CryptoFortune.io</h3>
                    <p>Plateforme sécurisée d'échanges cryptomonnaies avec des fonctionnalités avancées pour tous vos besoins d'investissement.</p>
                </div>
                <div class="footer-column">
                    <h3>Navigation</h3>
                    <ul>
                        <li><a href="#">Accueil</a></li>
                        <li><a href="#">Marché</a></li>
                        <li><a href="#">Transactions</a></li>
                        <li><a href="#">À propos</a></li>
                        <li><a href="#">Support</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h3>Légal</h3>
                    <ul>
                        <li><a href="#">Conditions d'utilisation</a></li>
                        <li><a href="#">Politique de confidentialité</a></li>
                        <li><a href="#">Politique des cookies</a></li>
                        <li><a href="#">Mentions légales</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h3>Contact</h3>
                    <ul>
                        <li><a href="#">Support: support@cryptofortune.io</a></li>
                        <li><a href="#">Partnerships: partners@cryptofortune.io</a></li>
                        <li><a href="#">Carrières: careers@cryptofortune.io</a></li>
                    </ul>
                </div>
            </div>
            <div class="copyright">
                <p>&copy; 2023 CryptoFortune.io. Tous droits réservés.</p>
            </div>
        </div>
    </footer>

    <!-- Login Modal -->
    <div class="modal" id="loginModal">
        <div class="modal-content">
            <span class="close-modal">&times;</span>
            <h2 class="modal-title">Connexion</h2>
            <form id="loginForm">
                <div class="form-group">
                    <label for="loginUsername">Nom d'utilisateur</label>
                    <input type="text" id="loginUsername" placeholder="Entrez votre nom d'utilisateur" required>
                </div>
                <div class="form-group">
                    <label for="loginPassword">Mot de passe</label>
                    <input type="password" id="loginPassword" placeholder="Entrez votre mot de passe" required>
                </div>
                <button type="submit" class="form-submit">Se connecter</button>
                <div class="form-footer">
                    <p>Mot de passe oublié? <a href="#">Réinitialiser</a></p>
                    <p>Pas encore inscrit? <a href="#" id="switchToRegister">Créer un compte</a></p>
                </div>
            </form>
        </div>
    </div>

    <!-- Register Modal -->
    <div class="modal" id="registerModal">
        <div class="modal-content">
            <span class="close-modal">&times;</span>
            <h2 class="modal-title">Inscription</h2>
            <form id="registerForm">
                <div class="form-group">
                    <label for="registerUsername">Nom d'utilisateur</label>
                    <input type="text" id="registerUsername" placeholder="Choisissez un nom d'utilisateur" required>
                </div>
                <div class="form-group">
                    <label for="registerEmail">Adresse email</label>
                    <input type="email" id="registerEmail" placeholder="Entrez votre adresse email" required>
                </div>
                <div class="form-group">
                    <label for="registerPassword">Mot de passe</label>
                    <input type="password" id="registerPassword" placeholder="Créez un mot de passe" required>
                </div>
                <div class="form-group">
                    <label for="registerConfirmPassword">Confirmer le mot de passe</label>
                    <input type="password" id="registerConfirmPassword" placeholder="Confirmez votre mot de passe" required>
                </div>
                <button type="submit" class="form-submit">S'inscrire</button>
                <div class="form-footer">
                    <p>Vous avez déjà un compte? <a href="#" id="switchToLogin">Se connecter</a></p>
                </div>
            </form>
        </div>
    </div>

    <!-- Dashboard (hidden by default) -->
    <section class="dashboard" id="dashboard">
        <div class="container">
            <div class="dashboard-header">
                <div class="welcome-message">
                    <h2>Bonjour, <span id="userName">Zayana Queen</span>!</h2>
                    <p>Bienvenue sur votre tableau de bord CryptoFortune</p>
                </div>
                <button class="btn btn-login" id="logoutBtn">Déconnexion</button>
            </div>

            <div class="balance-card">
                <div class="balance-title">Solde total</div>
                <div class="balance-amount">$12,458.75</div>
                <div class="balance-actions">
                    <button class="btn btn-primary">Déposer</button>
                    <button class="btn btn-outline">Retirer</button>
                    <button class="btn btn-outline">Transférer</button>
                </div>
            </div>

            <div class="dashboard-grid">
                <div class="transaction-history">
                    <h3>Historique des transactions</h3>
                    <table class="transaction-table">
                        <thead>
                            <tr>
                                <th>Date</th>
                                <th>Type</th>
                                <th>Actif</th>
                                <th>Montant</th>
                                <th>Statut</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>12 Nov 2023</td>
                                <td>Achat</td>
                                <td>Bitcoin</td>
                                <td>$1,250.00</td>
                                <td><span class="status status-completed">Complété</span></td>
                            </tr>
                            <tr>
                                <td>10 Nov 2023</td>
                                <td>Vente</td>
                                <td>Ethereum</td>
                                <td>$850.50</td>
                                <td><span class="status status-completed">Complété</span></td>
                            </tr>
                            <tr>
                                <td>08 Nov 2023</td>
                                <td>Dépôt</td>
                                <td>USDT</td>
                                <td>$2,000.00</td>
                                <td><span class="status status-completed">Complété</span></td>
                            </tr>
                            <tr>
                                <td>05 Nov 2023</td>
                                <td>Achat</td>
                                <td>Litecoin</td>
                                <td>$350.75</td>
                                <td><span class="status status-completed">Complété</span></td>
                            </tr>
                            <tr>
                                <td>02 Nov 2023</td>
                                <td>Transfert</td>
                                <td>Bitcoin</td>
                                <td>$500.00</td>
                                <td><span class="status status-pending">En attente</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div class="quick-actions">
                    <h3>Actions rapides</h3>
                    <div class="action-buttons">
                        <div class="action-btn">
                            <div class="action-icon">⬇️</div>
                            <p>Déposer</p>
                        </div>
                        <div class="action-btn">
                            <div class="action-icon">⬆️</div>
                            <p>Retirer</p>
                        </div>
                        <div class="action-btn">
                            <div class="action-icon">↔️</div>
                            <p>Transférer</p>
                        </div>
                        <div class="action-btn">
                            <div class="action-icon">💱</div>
                            <p>Échanger</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <script>
        // Modal functionality
        const loginModal = document.getElementById('loginModal');
        const registerModal = document.getElementById('registerModal');
        const loginBtn = document.getElementById('loginBtn');
        const registerBtn = document.getElementById('registerBtn');
        const switchToRegister = document.getElementById('switchToRegister');
        const switchToLogin = document.getElementById('switchToLogin');
        const closeModalButtons = document.querySelectorAll('.close-modal');
        const loginForm = document.getElementById('loginForm');
        const registerForm = document.getElementById('registerForm');
        const dashboard = document.getElementById('dashboard');
        const logoutBtn = document.getElementById('logoutBtn');
        const mainContent = document.querySelector('main');

        // Show modal function
        function showModal(modal) {
            modal.style.display = 'flex';
        }

        // Hide modal function
        function hideModal(modal) {
            modal.style.display = 'none';
        }

        // Login button click
        loginBtn.addEventListener('click', () => {
            showModal(loginModal);
        });

        // Register button click
        registerBtn.addEventListener('click', () => {
            showModal(registerModal);
        });

        // Switch to register form
        switchToRegister.addEventListener('click', (e) => {
            e.preventDefault();
            hideModal(loginModal);
            showModal(registerModal);
        });

        // Switch to login form
        switchToLogin.addEventListener('click', (e) => {
            e.preventDefault();
            hideModal(registerModal);
            showModal(loginModal);
        });

        // Close modal when clicking on X
        closeModalButtons.forEach(button => {
            button.addEventListener('click', () => {
                hideModal(loginModal);
                hideModal(registerModal);
            });
        });

        // Close
