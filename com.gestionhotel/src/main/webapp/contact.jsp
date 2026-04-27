<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.gestionhotel.modele.Utilisateur" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact — Hôtel JACKSON</title>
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
            --gray-soft:  #f4f4f0;
            --text-dark:  #1a1a2e;
            --text-muted: #6b7280;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Raleway', sans-serif;
            background-color: var(--gray-soft);
            color: var(--text-dark);
        }

        /* ===== NAVBAR UNIFIÉE ===== */
        .main-nav {
            background: linear-gradient(90deg, var(--navy) 0%, var(--navy-mid) 60%, var(--navy-light) 100%);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 40px;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 4px 20px rgba(0,0,0,0.4);
            border-bottom: 2px solid var(--gold);
        }

        .nav-logo {
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            padding: 14px 0;
        }
        .nav-logo i { color: var(--gold); font-size: 22px; }
        .nav-logo span {
            font-family: 'Playfair Display', serif;
            font-size: 20px;
            color: var(--white);
            letter-spacing: 1px;
        }
        .nav-logo span em { color: var(--gold); font-style: normal; }

        .nav-links {
            display: flex;
            align-items: center;
            list-style: none;
            gap: 2px;
        }
        .nav-links a {
            display: flex;
            align-items: center;
            gap: 7px;
            color: rgba(255,255,255,0.85);
            text-decoration: none;
            padding: 18px 15px;
            font-size: 13.5px;
            font-weight: 600;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            transition: color 0.25s, background 0.25s;
            border-bottom: 3px solid transparent;
        }
        .nav-links a i { font-size: 13px; color: var(--gold); }
        .nav-links a:hover, .nav-links a.active {
            color: var(--gold-light);
            border-bottom-color: var(--gold);
            background: rgba(201,168,76,0.08);
        }

        .nav-sep {
            width: 1px; height: 26px;
            background: rgba(201,168,76,0.3);
            margin: 0 8px;
        }

        .nav-auth { display: flex; align-items: center; gap: 10px; }

        .nav-auth .user-greeting {
            display: flex; align-items: center; gap: 8px;
            color: var(--gold-light);
            font-size: 13.5px; font-weight: 600;
        }
        .nav-auth .user-greeting i {
            font-size: 15px;
            background: var(--gold); color: var(--navy);
            width: 30px; height: 30px; border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
        }

        .btn-nav {
            display: inline-flex; align-items: center; gap: 7px;
            padding: 8px 18px; border-radius: 4px;
            font-size: 13px; font-weight: 600;
            text-decoration: none; transition: all 0.25s;
            letter-spacing: 0.5px; text-transform: uppercase;
        }
        .btn-nav-outline {
            border: 1.5px solid var(--gold);
            color: var(--gold); background: transparent;
        }
        .btn-nav-outline:hover { background: var(--gold); color: var(--navy); }
        .btn-nav-fill {
            background: var(--gold); color: var(--navy);
            border: 1.5px solid var(--gold);
        }
        .btn-nav-fill:hover { background: var(--gold-light); border-color: var(--gold-light); }
        .btn-nav-danger {
            border: 1.5px solid rgba(255,255,255,0.3);
            color: rgba(255,255,255,0.75); background: transparent;
        }
        .btn-nav-danger:hover { background: rgba(255,255,255,0.1); color: white; }

        /* ===== HERO BANNER ===== */
        .banner {
            position: relative;
            height: 320px;
            background-image: url('https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&w=1600&q=80');
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
        }
        .banner-overlay {
            position: absolute; inset: 0;
            background: linear-gradient(180deg, rgba(13,27,42,0.6) 0%, rgba(13,27,42,0.8) 100%);
        }
        .banner-content {
            position: relative; z-index: 2;
            animation: fadeUp 0.9s ease both;
        }
        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(30px); }
            to   { opacity: 1; transform: translateY(0); }
        }
        .banner-tag {
            display: inline-block;
            background: var(--gold); color: var(--navy);
            font-size: 11px; font-weight: 700;
            letter-spacing: 3px; text-transform: uppercase;
            padding: 6px 18px; border-radius: 2px;
            margin-bottom: 16px;
        }
        .banner-content h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(30px, 4vw, 52px);
            color: white; line-height: 1.2;
        }
        .banner-content h1 span { color: var(--gold-light); }
        .banner-content p {
            font-size: 15px; color: rgba(255,255,255,0.7);
            font-weight: 300; margin-top: 10px;
        }

        /* ===== MAIN CONTENT ===== */
        .page-wrap {
            max-width: 1100px;
            margin: 60px auto;
            padding: 0 40px 60px;
            display: grid;
            grid-template-columns: 1fr 380px;
            gap: 40px;
            align-items: start;
        }

        /* ===== FORM CARD ===== */
        .form-card {
            background: white;
            border-radius: 12px;
            border: 1px solid rgba(201,168,76,0.15);
            box-shadow: 0 8px 30px rgba(0,0,0,0.07);
            overflow: hidden;
            animation: fadeUp 0.6s ease 0.1s both;
        }
        .form-card-header {
            background: linear-gradient(90deg, var(--navy), var(--navy-mid));
            padding: 20px 28px;
            border-bottom: 2px solid var(--gold);
            display: flex; align-items: center; gap: 12px;
        }
        .form-card-header i { color: var(--gold); font-size: 18px; }
        .form-card-header h2 {
            font-family: 'Playfair Display', serif;
            font-size: 20px; color: white;
        }
        .form-card-header p {
            font-size: 12px; color: rgba(255,255,255,0.5);
            margin-top: 2px;
        }

        .form-body { padding: 30px 28px; }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            margin-bottom: 18px;
        }
        .form-group { display: flex; flex-direction: column; gap: 6px; }
        .form-group.full { grid-column: 1 / -1; }

        .form-label {
            display: flex; align-items: center; gap: 7px;
            font-size: 11px; font-weight: 700;
            color: var(--text-muted);
            text-transform: uppercase; letter-spacing: 0.8px;
        }
        .form-label i { color: var(--gold); font-size: 11px; }

        .form-input, .form-select, .form-textarea {
            padding: 11px 14px;
            border: 1.5px solid #e5e7eb;
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 14px;
            color: var(--text-dark);
            background: var(--gray-soft);
            transition: border-color 0.2s, box-shadow 0.2s, background 0.2s;
            outline: none;
            width: 100%;
        }
        .form-input:focus, .form-select:focus, .form-textarea:focus {
            border-color: var(--gold);
            background: white;
            box-shadow: 0 0 0 3px rgba(201,168,76,0.12);
        }
        .form-textarea { resize: vertical; min-height: 130px; line-height: 1.6; }

        .subject-options {
            display: flex; flex-wrap: wrap; gap: 8px;
        }
        .subject-chip {
            padding: 7px 14px;
            border: 1.5px solid #e5e7eb;
            border-radius: 20px;
            font-size: 12px; font-weight: 600;
            color: var(--text-muted);
            cursor: pointer;
            transition: all 0.2s;
            background: var(--gray-soft);
        }
        .subject-chip:hover, .subject-chip.active {
            border-color: var(--gold);
            background: var(--gold-pale);
            color: var(--navy);
        }

        .btn-send {
            width: 100%;
            padding: 13px;
            background: var(--gold);
            color: var(--navy);
            border: none; border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 14px; font-weight: 700;
            letter-spacing: 1px; text-transform: uppercase;
            cursor: pointer;
            display: flex; align-items: center; justify-content: center; gap: 9px;
            transition: all 0.25s;
            margin-top: 8px;
        }
        .btn-send:hover {
            background: var(--gold-light);
            transform: translateY(-1px);
            box-shadow: 0 8px 24px rgba(201,168,76,0.3);
        }

        /* ===== RIGHT COLUMN ===== */
        .right-col { display: flex; flex-direction: column; gap: 20px; }

        /* Info Card */
        .info-card {
            background: white;
            border-radius: 12px;
            border: 1px solid rgba(201,168,76,0.15);
            box-shadow: 0 8px 30px rgba(0,0,0,0.07);
            overflow: hidden;
            animation: fadeUp 0.6s ease 0.2s both;
        }
        .info-card-header {
            background: linear-gradient(90deg, var(--navy), var(--navy-mid));
            padding: 16px 22px;
            border-bottom: 2px solid var(--gold);
            display: flex; align-items: center; gap: 10px;
        }
        .info-card-header i { color: var(--gold); }
        .info-card-header h3 {
            font-family: 'Playfair Display', serif;
            font-size: 16px; color: white;
        }

        .contact-item {
            display: flex; align-items: flex-start; gap: 14px;
            padding: 16px 22px;
            border-bottom: 1px solid #f0ece3;
            transition: background 0.2s;
        }
        .contact-item:last-child { border-bottom: none; }
        .contact-item:hover { background: #fdf9f0; }

        .contact-icon {
            width: 40px; height: 40px;
            border-radius: 50%;
            background: var(--gold-pale);
            border: 1.5px solid rgba(201,168,76,0.3);
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }
        .contact-icon i { color: var(--gold); font-size: 15px; }

        .contact-detail strong {
            display: block; font-size: 13px;
            color: var(--navy); font-weight: 700;
            margin-bottom: 2px;
        }
        .contact-detail span {
            font-size: 13.5px; color: var(--text-muted);
        }

        /* Hours Card */
        .hours-card {
            background: linear-gradient(135deg, var(--navy) 0%, var(--navy-light) 100%);
            border-radius: 12px;
            border: 1px solid rgba(201,168,76,0.2);
            overflow: hidden;
            animation: fadeUp 0.6s ease 0.3s both;
        }
        .hours-card-header {
            padding: 16px 22px;
            border-bottom: 1px solid rgba(201,168,76,0.2);
            display: flex; align-items: center; gap: 10px;
        }
        .hours-card-header i { color: var(--gold); }
        .hours-card-header h3 {
            font-family: 'Playfair Display', serif;
            font-size: 16px; color: white;
        }

        .hours-list { padding: 8px 0; }
        .hours-row {
            display: flex; align-items: center; justify-content: space-between;
            padding: 10px 22px;
            border-bottom: 1px solid rgba(255,255,255,0.06);
            transition: background 0.2s;
        }
        .hours-row:last-child { border-bottom: none; }
        .hours-row:hover { background: rgba(201,168,76,0.05); }
        .hours-service {
            display: flex; align-items: center; gap: 8px;
            font-size: 13px; color: rgba(255,255,255,0.6);
        }
        .hours-service i { color: var(--gold); font-size: 12px; width: 14px; }
        .hours-time {
            font-size: 13px; font-weight: 700;
            color: var(--gold);
        }

        /* Social Card */
        .social-card {
            background: white;
            border-radius: 12px;
            border: 1px solid rgba(201,168,76,0.15);
            padding: 20px 22px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.05);
            animation: fadeUp 0.6s ease 0.4s both;
        }
        .social-card h4 {
            font-family: 'Playfair Display', serif;
            font-size: 15px; color: var(--navy);
            margin-bottom: 14px;
            display: flex; align-items: center; gap: 8px;
        }
        .social-card h4 i { color: var(--gold); }
        .social-links {
            display: flex; gap: 10px;
        }
        .social-btn {
            flex: 1;
            display: flex; align-items: center; justify-content: center; gap: 7px;
            padding: 9px 10px;
            border-radius: 6px;
            border: 1.5px solid #e5e7eb;
            color: var(--text-muted);
            text-decoration: none;
            font-size: 12px; font-weight: 600;
            transition: all 0.2s;
        }
        .social-btn:hover {
            border-color: var(--gold);
            background: var(--gold-pale);
            color: var(--navy);
        }
        .social-btn i { font-size: 14px; color: var(--gold); }

        /* Map placeholder */
        .map-card {
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid rgba(201,168,76,0.15);
            box-shadow: 0 4px 16px rgba(0,0,0,0.07);
            animation: fadeUp 0.6s ease 0.5s both;
            position: relative;
            height: 180px;
            background:
                linear-gradient(rgba(13,27,42,0.6), rgba(13,27,42,0.6)),
                url('https://images.unsplash.com/photo-1524661135-423995f22d0b?auto=format&fit=crop&w=800&q=80');
            background-size: cover;
            background-position: center;
            display: flex; align-items: center; justify-content: center;
        }
        .map-pin {
            text-align: center;
        }
        .map-pin i { font-size: 32px; color: var(--gold); margin-bottom: 8px; display: block; }
        .map-pin strong { display: block; color: white; font-size: 14px; }
        .map-pin span { color: rgba(255,255,255,0.6); font-size: 12px; }

        /* ===== SUCCESS MESSAGE ===== */
        .alert-success {
            background: #f0fdf4;
            border: 1px solid rgba(74,222,128,0.4);
            border-left: 4px solid #4ade80;
            border-radius: 6px;
            padding: 14px 18px;
            margin-bottom: 20px;
            display: flex; align-items: center; gap: 10px;
            font-size: 14px; color: #166534;
        }
        .alert-success i { color: #4ade80; font-size: 16px; }

        /* ===== FOOTER ===== */
        footer {
            background: var(--navy);
            border-top: 2px solid var(--gold);
            padding: 24px 40px;
            display: flex; align-items: center;
            justify-content: space-between; flex-wrap: wrap; gap: 12px;
        }
        .footer-logo { display: flex; align-items: center; gap: 8px; text-decoration: none; }
        .footer-logo i { color: var(--gold); font-size: 18px; }
        .footer-logo span { font-family: 'Playfair Display', serif; color: white; font-size: 16px; }
        footer p { font-size: 13px; color: rgba(255,255,255,0.4); }
        .footer-socials { display: flex; gap: 12px; }
        .footer-socials a {
            width: 34px; height: 34px;
            border: 1px solid rgba(201,168,76,0.3); border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            color: rgba(255,255,255,0.5); text-decoration: none;
            font-size: 13px; transition: all 0.25s;
        }
        .footer-socials a:hover { border-color: var(--gold); color: var(--gold); }

        @media (max-width: 900px) {
            .page-wrap { grid-template-columns: 1fr; }
            .form-row { grid-template-columns: 1fr; }
        }
        @media (max-width: 600px) {
            .main-nav { padding: 0 16px; }
            .nav-links { display: none; }
            .page-wrap { padding: 0 16px 40px; margin-top: 30px; }
            footer { flex-direction: column; text-align: center; }
        }
    </style>
</head>
<body>

<%
    Utilisateur u = (Utilisateur) session.getAttribute("utilisateurConnecte");
    String successMsg = request.getParameter("success");
%>

<!-- ===== NAVBAR ===== -->
<nav class="main-nav">
    <a href="index.jsp" class="nav-logo">
        <i class="fa fa-building-columns"></i>
        <span>Hôtel <em>JACKSON</em></span>
    </a>

    <ul class="nav-links">
        <li><a href="index.jsp"><i class="fa fa-house"></i> Accueil</a></li>
        <li><a href="aPropos.jsp"><i class="fa fa-circle-info"></i> À propos</a></li>
        <li><a href="chambres.jsp"><i class="fa fa-bed"></i> Chambres</a></li>
        <li><a href="ReservationServlet"><i class="fa fa-calendar-check"></i> Réservations</a></li>
        <li><a href="contact.jsp" class="active"><i class="fa fa-envelope"></i> Contact</a></li>
        <% if (u != null && "admin".equalsIgnoreCase(u.getRole())) { %>
            <li><div class="nav-sep"></div></li>
            <li><a href="gestionAdmin.jsp" style="color:var(--gold);">
                <i class="fa fa-shield-halved"></i> Admin
            </a></li>
        <% } %>
    </ul>

    <div class="nav-auth">
        <% if (u != null) { %>
            <div class="user-greeting">
                <i class="fa fa-user"></i>
                Bonjour, <%= u.getNom() %>
            </div>
            <a href="dashboard.jsp" class="btn-nav btn-nav-outline">
                <i class="fa fa-gauge-high"></i> Dashboard
            </a>
            <a href="LogoutServlet" class="btn-nav btn-nav-danger">
                <i class="fa fa-right-from-bracket"></i> Déconnexion
            </a>
        <% } else { %>
            <a href="login.jsp" class="btn-nav btn-nav-outline">
                <i class="fa fa-right-to-bracket"></i> Connexion
            </a>
            <a href="inscription.jsp" class="btn-nav btn-nav-fill">
                <i class="fa fa-user-plus"></i> Inscription
            </a>
        <% } %>
    </div>
</nav>

<!-- ===== BANNER ===== -->
<div class="banner">
    <div class="banner-overlay"></div>
    <div class="banner-content">
        <span class="banner-tag"><i class="fa fa-envelope"></i> &nbsp; Contactez-nous</span>
        <h1>Nous sommes à votre <span>écoute</span></h1>
        <p>Notre équipe vous répond dans les plus brefs délais.</p>
    </div>
</div>

<!-- ===== MAIN CONTENT ===== -->
<div class="page-wrap">

    <!-- LEFT : FORM -->
    <div class="form-card">
        <div class="form-card-header">
            <i class="fa fa-paper-plane"></i>
            <div>
                <h2>Envoyez-nous un message</h2>
                <p>Remplissez le formulaire ci-dessous, nous vous répondrons rapidement.</p>
            </div>
        </div>

        <div class="form-body">

            <% if ("1".equals(successMsg)) { %>
            <div class="alert-success">
                <i class="fa fa-circle-check"></i>
                Votre message a bien été envoyé ! Nous vous répondrons sous 24h.
            </div>
            <% } %>

            <form action="contact.jsp?success=1" method="post">

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label"><i class="fa fa-user"></i> Votre nom</label>
                        <input class="form-input" type="text" name="nom"
                               placeholder="Jean Dupont"
                               value="<%= (u != null ? u.getNom() : "") %>"
                               required>
                    </div>
                    <div class="form-group">
                        <label class="form-label"><i class="fa fa-envelope"></i> Votre email</label>
                        <input class="form-input" type="email" name="email"
                               placeholder="jean@exemple.com"
                               value="<%= (u != null ? u.getEmail() : "") %>"
                               required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label"><i class="fa fa-phone"></i> Téléphone</label>
                        <input class="form-input" type="tel" name="telephone"
                               placeholder="+509 XXXX XXXX">
                    </div>
                    <div class="form-group">
                        <label class="form-label"><i class="fa fa-tag"></i> Objet</label>
                        <select class="form-select" name="objet">
                            <option value="">Sélectionnez un objet...</option>
                            <option value="reservation">Demande de réservation</option>
                            <option value="information">Demande d'information</option>
                            <option value="reclamation">Réclamation</option>
                            <option value="autre">Autre</option>
                        </select>
                    </div>
                </div>

                <div class="form-group" style="margin-bottom:20px;">
                    <label class="form-label"><i class="fa fa-message"></i> Votre message</label>
                    <textarea class="form-textarea" name="message"
                              placeholder="Décrivez votre demande en détail..."
                              required></textarea>
                </div>

                <button type="submit" class="btn-send">
                    <i class="fa fa-paper-plane"></i> Envoyer le message
                </button>
            </form>
        </div>
    </div>

    <!-- RIGHT : INFO + HOURS + SOCIAL + MAP -->
    <div class="right-col">

        <!-- Coordonnées -->
        <div class="info-card">
            <div class="info-card-header">
                <i class="fa fa-address-book"></i>
                <h3>Nos coordonnées</h3>
            </div>

            <div class="contact-item">
                <div class="contact-icon"><i class="fa fa-location-dot"></i></div>
                <div class="contact-detail">
                    <strong>Adresse</strong>
                    <span>Cap-Haïtien, Haïti</span>
                </div>
            </div>
            <div class="contact-item">
                <div class="contact-icon"><i class="fa fa-phone"></i></div>
                <div class="contact-detail">
                    <strong>Téléphone</strong>
                    <span>+509 4116 9533</span>
                </div>
            </div>
            <div class="contact-item">
                <div class="contact-icon"><i class="fa fa-envelope"></i></div>
                <div class="contact-detail">
                    <strong>Email</strong>
                    <span>contact@hotel-jackson.ht</span>
                </div>
            </div>
            <div class="contact-item">
                <div class="contact-icon"><i class="fa fa-clock"></i></div>
                <div class="contact-detail">
                    <strong>Réception</strong>
                    <span>Ouverte 24h / 24 — 7j / 7</span>
                </div>
            </div>
        </div>

        <!-- Horaires -->
        <div class="hours-card">
            <div class="hours-card-header">
                <i class="fa fa-calendar-days"></i>
                <h3>Horaires des services</h3>
            </div>
            <div class="hours-list">
                <div class="hours-row">
                    <span class="hours-service"><i class="fa fa-concierge-bell"></i> Réception</span>
                    <span class="hours-time">24h / 24</span>
                </div>
                <div class="hours-row">
                    <span class="hours-service"><i class="fa fa-utensils"></i> Restaurant</span>
                    <span class="hours-time">07h — 23h</span>
                </div>
                <div class="hours-row">
                    <span class="hours-service"><i class="fa fa-spa"></i> Spa</span>
                    <span class="hours-time">09h — 21h</span>
                </div>
                <div class="hours-row">
                    <span class="hours-service"><i class="fa fa-swimming-pool"></i> Piscine</span>
                    <span class="hours-time">08h — 22h</span>
                </div>
                <div class="hours-row">
                    <span class="hours-service"><i class="fa fa-dumbbell"></i> Salle de sport</span>
                    <span class="hours-time">06h — 23h</span>
                </div>
            </div>
        </div>

        <!-- Réseaux sociaux -->
        <div class="social-card">
            <h4><i class="fa fa-share-nodes"></i> Suivez-nous</h4>
            <div class="social-links">
                <a href="#" class="social-btn"><i class="fab fa-facebook-f"></i> Facebook</a>
                <a href="#" class="social-btn"><i class="fab fa-instagram"></i> Instagram</a>
                <a href="#" class="social-btn"><i class="fab fa-whatsapp"></i> WhatsApp</a>
            </div>
        </div>

        <!-- Map placeholder -->
        <div class="map-card">
            <div class="map-pin">
                <i class="fa fa-location-dot"></i>
                <strong>Hôtel JACKSON</strong>
                <span>Cap-Haïtien, Haïti</span>
            </div>
        </div>

    </div><!-- end right-col -->
</div><!-- end page-wrap -->

<!-- ===== FOOTER ===== -->
<footer>
    <a href="index.jsp" class="footer-logo">
        <i class="fa fa-building-columns"></i>
        <span>Hôtel JACKSON</span>
    </a>
    <p>&copy; 2026 Hôtel JACKSON Booking System — Tous droits réservés</p>
    <div class="footer-socials">
        <a href="#"><i class="fab fa-facebook-f"></i></a>
        <a href="#"><i class="fab fa-instagram"></i></a>
        <a href="#"><i class="fab fa-twitter"></i></a>
        <a href="#"><i class="fab fa-whatsapp"></i></a>
    </div>
</footer>

<script>
    /* Subject chips toggle */
    document.querySelectorAll('.subject-chip').forEach(chip => {
        chip.addEventListener('click', function() {
            document.querySelectorAll('.subject-chip').forEach(c => c.classList.remove('active'));
            this.classList.add('active');
        });
    });

    /* Auto-dismiss success alert after 5s */
    const alert = document.querySelector('.alert-success');
    if (alert) {
        setTimeout(() => {
            alert.style.transition = 'opacity 0.5s';
            alert.style.opacity = '0';
            setTimeout(() => alert.remove(), 500);
        }, 5000);
    }
</script>

</body>
</html>
