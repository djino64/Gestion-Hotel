<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion JACKSON FAMILY</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Raleway:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --navy:       #0d1b2a;
            --navy-mid:   #1b2e45;
            --navy-light: #243b55;
            --gold:       #c9a84c;
            --gold-light: #e8c97a;
            --gold-pale:  #fdf3d7;
            --white:      #ffffff;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Raleway', sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* ===== LAYOUT SPLIT ===== */
        .page-wrapper {
            flex: 1;
            display: grid;
            grid-template-columns: 1fr 1fr;
            min-height: 100vh;
        }

        /* ===== CÔTÉ GAUCHE — IMAGE ===== */
        .left-panel {
            position: relative;
            background-image: url('https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=900&q=80');
            background-size: cover;
            background-position: center;
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            padding: 50px;
        }

        .left-panel::before {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(160deg, rgba(13,27,42,0.3) 0%, rgba(13,27,42,0.85) 100%);
        }

        .left-content {
            position: relative;
            z-index: 2;
        }

        .left-logo {
            position: absolute;
            top: 40px;
            left: 50px;
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            z-index: 2;
        }

        .left-logo i { color: var(--gold); font-size: 22px; }

        .left-logo span {
            font-family: 'Playfair Display', serif;
            font-size: 20px;
            color: white;
        }

        .left-logo span em { color: var(--gold); font-style: normal; }

        .left-tag {
            display: inline-block;
            background: var(--gold);
            color: var(--navy);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
            padding: 5px 14px;
            border-radius: 2px;
            margin-bottom: 16px;
        }

        .left-content h2 {
            font-family: 'Playfair Display', serif;
            font-size: 36px;
            color: white;
            line-height: 1.2;
            margin-bottom: 14px;
        }

        .left-content h2 span { color: var(--gold-light); }

        .left-content p {
            color: rgba(255,255,255,0.65);
            font-size: 14.5px;
            line-height: 1.7;
            max-width: 360px;
            margin-bottom: 28px;
        }

        .left-features {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .left-feat {
            display: flex;
            align-items: center;
            gap: 12px;
            color: rgba(255,255,255,0.75);
            font-size: 13.5px;
        }

        .left-feat i {
            color: var(--gold);
            font-size: 14px;
            width: 18px;
        }

        /* ===== CÔTÉ DROIT — FORMULAIRE ===== */
        .right-panel {
            background: var(--navy);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 60px 50px;
            position: relative;
            overflow: hidden;
        }

        /* Décoration géométrique de fond */
        .right-panel::before {
            content: "";
            position: absolute;
            width: 400px;
            height: 400px;
            border: 1px solid rgba(201,168,76,0.07);
            border-radius: 50%;
            top: -100px;
            right: -100px;
        }

        .right-panel::after {
            content: "";
            position: absolute;
            width: 250px;
            height: 250px;
            border: 1px solid rgba(201,168,76,0.07);
            border-radius: 50%;
            bottom: -60px;
            left: -60px;
        }

        .form-box {
            width: 100%;
            max-width: 400px;
            position: relative;
            z-index: 2;
            animation: slideIn 0.6s ease both;
        }

        @keyframes slideIn {
            from { opacity: 0; transform: translateY(30px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        .form-header {
            text-align: center;
            margin-bottom: 36px;
        }

        .form-icon {
            width: 64px;
            height: 64px;
            background: rgba(201,168,76,0.12);
            border: 2px solid var(--gold);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 18px;
        }

        .form-icon i {
            color: var(--gold);
            font-size: 24px;
        }

        .form-header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 30px;
            color: white;
            margin-bottom: 8px;
        }

        .form-header p {
            color: rgba(255,255,255,0.45);
            font-size: 14px;
        }

        /* Message d'erreur */
        .error-box {
            display: flex;
            align-items: center;
            gap: 10px;
            background: rgba(220, 53, 69, 0.12);
            border: 1px solid rgba(220, 53, 69, 0.35);
            border-radius: 6px;
            padding: 12px 16px;
            margin-bottom: 22px;
        }

        .error-box i { color: #e05261; font-size: 14px; }

        .error-box span {
            color: #e05261;
            font-size: 13.5px;
        }

        /* Champs */
        .field-group {
            margin-bottom: 18px;
        }

        .field-group label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            color: rgba(255,255,255,0.5);
            letter-spacing: 1.5px;
            text-transform: uppercase;
            margin-bottom: 8px;
        }

        .field-wrap {
            position: relative;
        }

        .field-wrap i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gold);
            font-size: 14px;
            pointer-events: none;
        }

        .field-wrap input {
            width: 100%;
            padding: 14px 16px 14px 44px;
            background: rgba(255,255,255,0.05);
            border: 1.5px solid rgba(201,168,76,0.2);
            border-radius: 6px;
            color: white;
            font-family: 'Raleway', sans-serif;
            font-size: 14.5px;
            transition: border-color 0.25s, background 0.25s;
            outline: none;
        }

        .field-wrap input::placeholder { color: rgba(255,255,255,0.25); }

        .field-wrap input:focus {
            border-color: var(--gold);
            background: rgba(201,168,76,0.06);
        }

        /* Toggle mot de passe */
        .field-wrap .toggle-pw {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(255,255,255,0.3);
            font-size: 14px;
            cursor: pointer;
            pointer-events: all;
            transition: color 0.2s;
        }

        .field-wrap .toggle-pw:hover { color: var(--gold); }

        /* Lien mot de passe oublié */
        .forgot-link {
            text-align: right;
            margin-top: -10px;
            margin-bottom: 26px;
        }

        .forgot-link a {
            font-size: 12.5px;
            color: rgba(255,255,255,0.35);
            text-decoration: none;
            transition: color 0.2s;
        }

        .forgot-link a:hover { color: var(--gold); }

        /* Bouton submit */
        .btn-submit {
            width: 100%;
            padding: 15px;
            background: var(--gold);
            color: var(--navy);
            border: none;
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 14px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.25s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            margin-bottom: 24px;
        }

        .btn-submit:hover {
            background: var(--gold-light);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(201,168,76,0.3);
        }

        .btn-submit:active { transform: translateY(0); }

        /* Séparateur */
        .divider {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 22px;
        }

        .divider::before,
        .divider::after {
            content: "";
            flex: 1;
            height: 1px;
            background: rgba(255,255,255,0.08);
        }

        .divider span {
            font-size: 12px;
            color: rgba(255,255,255,0.3);
            white-space: nowrap;
        }

        /* Lien inscription */
        .signup-row {
            text-align: center;
            font-size: 14px;
            color: rgba(255,255,255,0.4);
        }

        .signup-row a {
            color: var(--gold);
            text-decoration: none;
            font-weight: 700;
            margin-left: 5px;
            transition: color 0.2s;
        }

        .signup-row a:hover { color: var(--gold-light); }

        /* Lien retour accueil */
        .back-home {
            position: absolute;
            top: 30px;
            left: 30px;
            display: flex;
            align-items: center;
            gap: 7px;
            color: rgba(255,255,255,0.3);
            font-size: 13px;
            text-decoration: none;
            transition: color 0.2s;
            z-index: 3;
        }

        .back-home:hover { color: var(--gold); }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 768px) {
            .page-wrapper { grid-template-columns: 1fr; }
            .left-panel { display: none; }
            .right-panel { padding: 50px 28px; min-height: 100vh; }
            .back-home { top: 20px; left: 20px; }
        }
    </style>
</head>
<body>

<div class="page-wrapper">

    <!-- ===== PANNEAU GAUCHE ===== -->
    <div class="left-panel">
        <a href="index.jsp" class="left-logo">
            <i class="fa fa-building-columns"></i>
            <span>Hôtel <em>Royal</em></span>
        </a>

        <div class="left-content">
            <span class="left-tag"><i class="fa fa-star"></i> &nbsp; Bienvenue</span>
            <h2>Votre <span>séjour de rêve</span> commence ici</h2>
            <p>Connectez-vous pour accéder à vos réservations, gérer votre profil et profiter de nos offres exclusives.</p>
            <div class="left-features">
                <div class="left-feat"><i class="fa fa-check-circle"></i> Réservations rapides et sécurisées</div>
                <div class="left-feat"><i class="fa fa-check-circle"></i> Accès à vos historiques de séjour</div>
                <div class="left-feat"><i class="fa fa-check-circle"></i> Offres et promotions membres</div>
                <div class="left-feat"><i class="fa fa-check-circle"></i> Support client prioritaire</div>
            </div>
        </div>
    </div>

    <!-- ===== PANNEAU DROIT — FORMULAIRE ===== -->
    <div class="right-panel">

        <a href="index.jsp" class="back-home">
            <i class="fa fa-arrow-left"></i> Accueil
        </a>

        <div class="form-box">

            <div class="form-header">
                <div class="form-icon">
                    <i class="fa fa-right-to-bracket"></i>
                </div>
                <h1>Connexion</h1>
                <p>Entrez vos identifiants pour accéder à votre espace</p>
            </div>

            <%
                String erreur = (String) request.getAttribute("erreur");
                if(erreur != null) {
            %>
            <div class="error-box">
                <i class="fa fa-circle-exclamation"></i>
                <span><%= erreur %></span>
            </div>
            <% } %>

            <form action="LoginServlet" method="post">

                <div class="field-group">
                    <label>Adresse e-mail</label>
                    <div class="field-wrap">
                        <i class="fa fa-envelope"></i>
                        <input type="email" name="email" placeholder="votre@email.com" required>
                    </div>
                </div>

                <div class="field-group">
                    <label>Mot de passe</label>
                    <div class="field-wrap">
                        <i class="fa fa-lock"></i>
                        <input type="password" name="motDePasse" id="pwField" placeholder="••••••••" required>
                        <i class="fa fa-eye toggle-pw" id="togglePw"></i>
                    </div>
                </div>

                <div class="forgot-link">
                    <a href="#">Mot de passe oublié ?</a>
                </div>

                <button type="submit" class="btn-submit">
                    <i class="fa fa-right-to-bracket"></i>
                    Se connecter
                </button>

            </form>

            <div class="divider"><span>Pas encore de compte ?</span></div>

            <div class="signup-row">
                Rejoignez-nous —
                <a href="inscription.jsp"><i class="fa fa-user-plus"></i> Créer un compte</a>
            </div>

        </div>
    </div>
</div>

<script>
    const toggle = document.getElementById('togglePw');
    const pw     = document.getElementById('pwField');
    toggle.addEventListener('click', () => {
        const isText = pw.type === 'text';
        pw.type = isText ? 'password' : 'text';
        toggle.className = isText ? 'fa fa-eye toggle-pw' : 'fa fa-eye-slash toggle-pw';
    });
</script>

</body>
</html>
