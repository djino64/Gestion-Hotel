<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription — Hôtel JACKSON</title>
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
        }

        /* ===== LAYOUT SPLIT ===== */
        .page-wrapper {
            flex: 1;
            display: grid;
            grid-template-columns: 1fr 1fr;
            min-height: 100vh;
        }

        /* ===== CÔTÉ GAUCHE — FORMULAIRE ===== */
        .left-panel {
            background: var(--navy);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 50px 50px;
            position: relative;
            overflow: hidden;
        }

        .left-panel::before {
            content: "";
            position: absolute;
            width: 420px;
            height: 420px;
            border: 1px solid rgba(201,168,76,0.07);
            border-radius: 50%;
            bottom: -120px;
            left: -100px;
        }

        .left-panel::after {
            content: "";
            position: absolute;
            width: 220px;
            height: 220px;
            border: 1px solid rgba(201,168,76,0.07);
            border-radius: 50%;
            top: -50px;
            right: -50px;
        }

        .back-home {
            position: absolute;
            top: 28px;
            left: 28px;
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

        .form-box {
            width: 100%;
            max-width: 420px;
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
            margin-bottom: 32px;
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
            margin: 0 auto 16px;
        }

        .form-icon i { color: var(--gold); font-size: 24px; }

        .form-header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            color: white;
            margin-bottom: 7px;
        }

        .form-header p {
            color: rgba(255,255,255,0.4);
            font-size: 13.5px;
        }

        /* Message d'erreur */
        .error-box {
            display: flex;
            align-items: center;
            gap: 10px;
            background: rgba(220,53,69,0.12);
            border: 1px solid rgba(220,53,69,0.35);
            border-radius: 6px;
            padding: 12px 16px;
            margin-bottom: 20px;
        }

        .error-box i { color: #e05261; font-size: 14px; }
        .error-box span { color: #e05261; font-size: 13.5px; }

        /* Champs deux colonnes */
        .fields-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-bottom: 14px;
        }

        .field-full { grid-column: 1 / -1; }

        .field-group { display: flex; flex-direction: column; }

        .field-group label {
            font-size: 11px;
            font-weight: 700;
            color: rgba(255,255,255,0.45);
            letter-spacing: 1.5px;
            text-transform: uppercase;
            margin-bottom: 7px;
        }

        .field-wrap { position: relative; }

        .field-wrap i.field-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gold);
            font-size: 13px;
            pointer-events: none;
        }

        .field-wrap input {
            width: 100%;
            padding: 13px 14px 13px 40px;
            background: rgba(255,255,255,0.05);
            border: 1.5px solid rgba(201,168,76,0.2);
            border-radius: 6px;
            color: white;
            font-family: 'Raleway', sans-serif;
            font-size: 14px;
            transition: border-color 0.25s, background 0.25s;
            outline: none;
        }

        .field-wrap input::placeholder { color: rgba(255,255,255,0.2); }

        .field-wrap input:focus {
            border-color: var(--gold);
            background: rgba(201,168,76,0.06);
        }

        /* Indicateur de force du mot de passe */
        .pw-strength {
            margin-top: 8px;
            display: flex;
            gap: 5px;
        }

        .pw-bar {
            flex: 1;
            height: 3px;
            background: rgba(255,255,255,0.08);
            border-radius: 2px;
            transition: background 0.3s;
        }

        .pw-bar.weak   { background: #e05261; }
        .pw-bar.medium { background: var(--gold); }
        .pw-bar.strong { background: #2ecc71; }

        .pw-label {
            font-size: 11px;
            color: rgba(255,255,255,0.3);
            margin-top: 5px;
            min-height: 14px;
        }

        /* Toggle mot de passe */
        .toggle-pw {
            position: absolute;
            right: 13px;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(255,255,255,0.3);
            font-size: 13px;
            cursor: pointer;
            transition: color 0.2s;
        }

        .toggle-pw:hover { color: var(--gold); }

        /* CGU */
        .cgu-row {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            margin-bottom: 22px;
        }

        .cgu-row input[type="checkbox"] {
            width: 16px;
            height: 16px;
            margin-top: 2px;
            accent-color: var(--gold);
            cursor: pointer;
            flex-shrink: 0;
        }

        .cgu-row label {
            font-size: 12.5px;
            color: rgba(255,255,255,0.4);
            line-height: 1.5;
            cursor: pointer;
        }

        .cgu-row label a {
            color: var(--gold);
            text-decoration: none;
        }

        .cgu-row label a:hover { color: var(--gold-light); }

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
            margin-bottom: 22px;
        }

        .btn-submit:hover {
            background: var(--gold-light);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(201,168,76,0.3);
        }

        .btn-submit:active { transform: translateY(0); }

        .divider {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 20px;
        }

        .divider::before, .divider::after {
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

        .login-row {
            text-align: center;
            font-size: 13.5px;
            color: rgba(255,255,255,0.4);
        }

        .login-row a {
            color: var(--gold);
            text-decoration: none;
            font-weight: 700;
            margin-left: 5px;
        }

        .login-row a:hover { color: var(--gold-light); }

        /* ===== CÔTÉ DROIT — IMAGE ===== */
        .right-panel {
            position: relative;
            background-image: url('https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=900&q=80');
            background-size: cover;
            background-position: center;
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            padding: 50px;
        }

        .right-panel::before {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(160deg, rgba(13,27,42,0.25) 0%, rgba(13,27,42,0.82) 100%);
        }

        .right-logo {
            position: absolute;
            top: 40px;
            right: 50px;
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            z-index: 2;
        }

        .right-logo i { color: var(--gold); font-size: 20px; }

        .right-logo span {
            font-family: 'Playfair Display', serif;
            font-size: 19px;
            color: white;
        }

        .right-logo span em { color: var(--gold); font-style: normal; }

        .right-content {
            position: relative;
            z-index: 2;
        }

        .right-tag {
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

        .right-content h2 {
            font-family: 'Playfair Display', serif;
            font-size: 34px;
            color: white;
            line-height: 1.2;
            margin-bottom: 14px;
        }

        .right-content h2 span { color: var(--gold-light); }

        .right-content p {
            color: rgba(255,255,255,0.6);
            font-size: 14px;
            line-height: 1.7;
            max-width: 360px;
            margin-bottom: 26px;
        }

        .perks {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .perk {
            display: flex;
            align-items: center;
            gap: 12px;
            color: rgba(255,255,255,0.7);
            font-size: 13.5px;
        }

        .perk i { color: var(--gold); font-size: 14px; width: 18px; }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 900px) {
            .page-wrapper { grid-template-columns: 1fr; }
            .right-panel { display: none; }
            .left-panel { padding: 60px 28px; min-height: 100vh; }
            .fields-grid { grid-template-columns: 1fr; }
            .field-full { grid-column: 1; }
        }
    </style>
</head>
<body>

<div class="page-wrapper">

    <!-- ===== PANNEAU GAUCHE — FORMULAIRE ===== -->
    <div class="left-panel">

        <a href="index.jsp" class="back-home">
            <i class="fa fa-arrow-left"></i> Accueil
        </a>

        <div class="form-box">

            <div class="form-header">
                <div class="form-icon">
                    <i class="fa fa-user-plus"></i>
                </div>
                <h1>Créer un compte</h1>
                <p>Rejoignez l'Hôtel JACKSON et profitez de nos offres exclusives</p>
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

            <form action="InscriptionServlet" method="post">

                <div class="fields-grid">

                    <!-- Nom complet -->
                    <div class="field-group field-full">
                        <label>Nom complet</label>
                        <div class="field-wrap">
                            <i class="fa fa-user field-icon"></i>
                            <input type="text" name="nom" placeholder="TOUSSAINT KENSLEY" required />
                        </div>
                    </div>

                    <!-- Email -->
                    <div class="field-group field-full">
                        <label>Adresse e-mail</label>
                        <div class="field-wrap">
                            <i class="fa fa-envelope field-icon"></i>
                            <input type="email" name="email" placeholder="votre@email.com" required />
                        </div>
                    </div>

                    <!-- Mot de passe -->
                    <div class="field-group field-full">
                        <label>Mot de passe</label>
                        <div class="field-wrap">
                            <i class="fa fa-lock field-icon"></i>
                            <input type="password" name="motDePasse" id="pwField" placeholder="••••••••" required />
                            <i class="fa fa-eye toggle-pw" id="togglePw1"></i>
                        </div>
                        <div class="pw-strength">
                            <div class="pw-bar" id="bar1"></div>
                            <div class="pw-bar" id="bar2"></div>
                            <div class="pw-bar" id="bar3"></div>
                            <div class="pw-bar" id="bar4"></div>
                        </div>
                        <div class="pw-label" id="pwLabel"></div>
                    </div>

                    <!-- Confirmation -->
                    <div class="field-group field-full">
                        <label>Confirmer le mot de passe</label>
                        <div class="field-wrap">
                            <i class="fa fa-shield-halved field-icon"></i>
                            <input type="password" name="confirmation" id="confirmField" placeholder="••••••••" required />
                            <i class="fa fa-eye toggle-pw" id="togglePw2"></i>
                        </div>
                    </div>

                </div>

                <!-- CGU -->
                <div class="cgu-row">
                    <input type="checkbox" id="cgu" required />
                    <label for="cgu">
                        J'accepte les <a href="#">conditions d'utilisation</a> et la <a href="#">politique de confidentialité</a> de l'Hôtel Royal.
                    </label>
                </div>

                <button type="submit" class="btn-submit">
                    <i class="fa fa-user-plus"></i>
                    Créer mon compte
                </button>

            </form>

            <div class="divider"><span>Déjà membre ?</span></div>

            <div class="login-row">
                Connectez-vous à votre espace —
                <a href="login.jsp"><i class="fa fa-right-to-bracket"></i> Se connecter</a>
            </div>

        </div>
    </div>

    <!-- ===== PANNEAU DROIT — IMAGE ===== -->
    <div class="right-panel">

        <a href="index.jsp" class="right-logo">
            <i class="fa fa-building-columns"></i>
            <span>Hôtel <em>JACKSON</em></span>
        </a>

        <div class="right-content">
            <span class="right-tag"><i class="fa fa-crown"></i> &nbsp; Membres</span>
            <h2>Rejoignez notre <span>famille JACKSON</span></h2>
            <p>En créant votre compte, vous accédez à un monde de privilèges et de services personnalisés.</p>
            <div class="perks">
                <div class="perk"><i class="fa fa-tag"></i> Tarifs préférentiels membres</div>
                <div class="perk"><i class="fa fa-calendar-check"></i> Gestion facile de vos réservations</div>
                <div class="perk"><i class="fa fa-bell"></i> Alertes et offres en avant-première</div>
                <div class="perk"><i class="fa fa-headset"></i> Assistance personnalisée 24h/24</div>
                <div class="perk"><i class="fa fa-gem"></i> Programme de fidélité exclusif</div>
            </div>
        </div>

    </div>

</div>

<script>
    /* Toggle mot de passe #1 */
    document.getElementById('togglePw1').addEventListener('click', function() {
        const pw = document.getElementById('pwField');
        const isText = pw.type === 'text';
        pw.type = isText ? 'password' : 'text';
        this.className = isText ? 'fa fa-eye toggle-pw' : 'fa fa-eye-slash toggle-pw';
    });

    /* Toggle mot de passe #2 */
    document.getElementById('togglePw2').addEventListener('click', function() {
        const pw = document.getElementById('confirmField');
        const isText = pw.type === 'text';
        pw.type = isText ? 'password' : 'text';
        this.className = isText ? 'fa fa-eye toggle-pw' : 'fa fa-eye-slash toggle-pw';
    });

    /* Indicateur de force du mot de passe */
    document.getElementById('pwField').addEventListener('input', function() {
        const val = this.value;
        const bars  = [document.getElementById('bar1'), document.getElementById('bar2'),
                       document.getElementById('bar3'), document.getElementById('bar4')];
        const label = document.getElementById('pwLabel');

        bars.forEach(b => b.className = 'pw-bar');

        let score = 0;
        if(val.length >= 6)  score++;
        if(val.length >= 10) score++;
        if(/[A-Z]/.test(val) && /[0-9]/.test(val)) score++;
        if(/[^A-Za-z0-9]/.test(val)) score++;

        const levels = ['weak','weak','medium','strong','strong'];
        const labels = ['','Trop court','Faible','Moyen','Fort'];

        for(let i = 0; i < score; i++) bars[i].classList.add(levels[score]);
        label.textContent = val.length > 0 ? labels[score] : '';
        label.style.color = score <= 1 ? '#e05261' : score === 2 ? '#c9a84c' : '#2ecc71';
    });
</script>

</body>
</html>
