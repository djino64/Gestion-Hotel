<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.gestionhotel.modele.Utilisateur" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hôtel JACKSON Family Booking System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Raleway:wght@300;400;600&display=swap" rel="stylesheet">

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

        /* ===== NAVBAR UNIQUE (fusionnée) ===== */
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

        /* Logo */
        .nav-logo {
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            padding: 14px 0;
        }

        .nav-logo i {
            color: var(--gold);
            font-size: 22px;
        }

        .nav-logo span {
            font-family: 'Playfair Display', serif;
            font-size: 20px;
            color: var(--white);
            letter-spacing: 1px;
        }

        .nav-logo span em {
            color: var(--gold);
            font-style: normal;
        }

        /* Liens de navigation */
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

        .nav-links a i {
            font-size: 13px;
            color: var(--gold);
        }

        .nav-links a:hover {
            color: var(--gold-light);
            border-bottom-color: var(--gold);
            background: rgba(201,168,76,0.08);
        }

        .nav-links a.admin-link {
            color: var(--gold);
        }

        /* Séparateur vertical */
        .nav-sep {
            width: 1px;
            height: 26px;
            background: rgba(201,168,76,0.3);
            margin: 0 8px;
        }

        /* Boutons connexion/inscription dans la navbar */
        .nav-auth {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .nav-auth .user-greeting {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--gold-light);
            font-size: 13.5px;
            font-weight: 600;
        }

        .nav-auth .user-greeting i {
            font-size: 15px;
            background: var(--gold);
            color: var(--navy);
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .btn-nav {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 8px 18px;
            border-radius: 4px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.25s;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        .btn-nav-outline {
            border: 1.5px solid var(--gold);
            color: var(--gold);
            background: transparent;
        }

        .btn-nav-outline:hover {
            background: var(--gold);
            color: var(--navy);
        }

        .btn-nav-fill {
            background: var(--gold);
            color: var(--navy);
            border: 1.5px solid var(--gold);
        }

        .btn-nav-fill:hover {
            background: var(--gold-light);
            border-color: var(--gold-light);
        }

        .btn-nav-danger {
            border: 1.5px solid rgba(255,255,255,0.3);
            color: rgba(255,255,255,0.75);
            background: transparent;
        }

        .btn-nav-danger:hover {
            background: rgba(255,255,255,0.1);
            color: white;
        }

        /* ===== BANNIÈRE ===== */
        .banner {
            position: relative;
            height: 85vh;
            min-height: 520px;
            background-image: url('https://images.unsplash.com/photo-1584132967334-10e028bd69f7?auto=format&fit=crop&w=1600&q=80');
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
        }

        .banner-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(180deg, rgba(13,27,42,0.55) 0%, rgba(13,27,42,0.75) 100%);
        }

        .banner-content {
            position: relative;
            z-index: 2;
            max-width: 720px;
            padding: 0 20px;
            animation: fadeUp 1s ease both;
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(40px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        .banner-tag {
            display: inline-block;
            background: var(--gold);
            color: var(--navy);
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
            padding: 6px 18px;
            border-radius: 2px;
            margin-bottom: 20px;
        }

        .banner h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(34px, 5vw, 62px);
            color: white;
            line-height: 1.15;
            margin-bottom: 16px;
        }

        .banner h1 span {
            color: var(--gold-light);
        }

        .banner p {
            font-size: 17px;
            color: rgba(255,255,255,0.8);
            font-weight: 300;
            margin-bottom: 36px;
            line-height: 1.7;
        }

        .banner-btns {
            display: flex;
            gap: 16px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn-primary {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            padding: 14px 30px;
            background: var(--gold);
            color: var(--navy);
            text-decoration: none;
            border-radius: 4px;
            font-weight: 700;
            font-size: 14px;
            letter-spacing: 1px;
            text-transform: uppercase;
            transition: all 0.25s;
        }

        .btn-primary:hover {
            background: var(--gold-light);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(201,168,76,0.4);
        }

        .btn-secondary {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            padding: 13px 30px;
            border: 2px solid rgba(255,255,255,0.6);
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-weight: 600;
            font-size: 14px;
            letter-spacing: 1px;
            text-transform: uppercase;
            transition: all 0.25s;
        }

        .btn-secondary:hover {
            border-color: var(--gold);
            color: var(--gold-light);
            transform: translateY(-2px);
        }

        /* ===== BANDEAU STATS ===== */
        .stats-bar {
            background: var(--navy);
            display: flex;
            justify-content: center;
            gap: 0;
        }

        .stat-item {
            flex: 1;
            max-width: 220px;
            text-align: center;
            padding: 22px 16px;
            border-right: 1px solid rgba(201,168,76,0.2);
        }

        .stat-item:last-child { border-right: none; }

        .stat-item i {
            color: var(--gold);
            font-size: 22px;
            margin-bottom: 6px;
            display: block;
        }

        .stat-item strong {
            display: block;
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            color: white;
            line-height: 1.2;
        }

        .stat-item span {
            font-size: 12px;
            color: rgba(255,255,255,0.5);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* ===== SECTION GÉNÉRIQUE ===== */
        .section-block {
            padding: 70px 40px;
            max-width: 1100px;
            margin: auto;
        }

        .section-header {
            text-align: center;
            margin-bottom: 50px;
        }

        .section-label {
            display: inline-block;
            font-size: 11px;
            letter-spacing: 3px;
            text-transform: uppercase;
            color: var(--gold);
            font-weight: 700;
            margin-bottom: 10px;
        }

        .section-header h2 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(26px, 3vw, 40px);
            color: var(--navy);
            margin-bottom: 14px;
        }

        .section-divider {
            width: 60px;
            height: 3px;
            background: var(--gold);
            margin: 0 auto;
        }

        /* ===== SECTION À PROPOS ===== */
        .about-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 50px;
            align-items: center;
        }

        .about-img {
            position: relative;
            border-radius: 8px;
            overflow: hidden;
        }

        .about-img img {
            width: 100%;
            height: 400px;
            object-fit: cover;
            display: block;
            border-radius: 8px;
        }

        .about-img::after {
            content: "";
            position: absolute;
            bottom: -12px;
            right: -12px;
            width: 80%;
            height: 80%;
            border: 3px solid var(--gold);
            border-radius: 8px;
            z-index: -1;
        }

        .about-text p {
            font-size: 15.5px;
            line-height: 1.85;
            color: var(--text-muted);
            margin-bottom: 24px;
        }

        .about-features {
            display: flex;
            flex-direction: column;
            gap: 14px;
            margin-bottom: 28px;
        }

        .feature-row {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 14.5px;
            color: var(--navy);
            font-weight: 600;
        }

        .feature-row i {
            color: var(--gold);
            font-size: 16px;
            width: 20px;
        }

        .btn-gold {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 13px 28px;
            background: var(--gold);
            color: var(--navy);
            text-decoration: none;
            border-radius: 4px;
            font-weight: 700;
            font-size: 13px;
            letter-spacing: 1px;
            text-transform: uppercase;
            transition: all 0.25s;
        }

        .btn-gold:hover {
            background: var(--gold-light);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(201,168,76,0.35);
        }

        /* ===== CHAMBRES ===== */
        .rooms-section {
            background: var(--navy);
            padding: 70px 40px;
        }

        .rooms-section .section-header h2 { color: white; }
        .rooms-section .section-label { color: var(--gold-light); }

        .rooms-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
            max-width: 1100px;
            margin: 0 auto 36px;
        }

        .room-card {
            background: var(--navy-mid);
            border-radius: 8px;
            overflow: hidden;
            border: 1px solid rgba(201,168,76,0.15);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .room-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 16px 40px rgba(0,0,0,0.4);
            border-color: rgba(201,168,76,0.4);
        }

        .room-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            display: block;
            transition: transform 0.4s;
        }

        .room-card:hover img { transform: scale(1.04); }

        .room-img-wrap { overflow: hidden; }

        .room-body {
            padding: 20px;
        }

        .room-badge {
            display: inline-block;
            background: rgba(201,168,76,0.15);
            color: var(--gold);
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
            padding: 4px 10px;
            border-radius: 2px;
            margin-bottom: 10px;
        }

        .room-body h3 {
            font-family: 'Playfair Display', serif;
            color: white;
            font-size: 20px;
            margin-bottom: 8px;
        }

        .room-body p {
            color: rgba(255,255,255,0.55);
            font-size: 13.5px;
            line-height: 1.6;
            margin-bottom: 16px;
        }

        .room-amenities {
            display: flex;
            gap: 14px;
            margin-bottom: 18px;
        }

        .room-amenities span {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 12px;
            color: rgba(255,255,255,0.5);
        }

        .room-amenities i {
            color: var(--gold);
            font-size: 12px;
        }

        .room-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-top: 1px solid rgba(255,255,255,0.08);
            padding-top: 14px;
        }

        .room-price {
            font-size: 22px;
            font-family: 'Playfair Display', serif;
            color: var(--gold);
        }

        .room-price small {
            font-family: 'Raleway', sans-serif;
            font-size: 11px;
            color: rgba(255,255,255,0.4);
        }

        .btn-room {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 9px 18px;
            background: transparent;
            border: 1.5px solid var(--gold);
            color: var(--gold);
            text-decoration: none;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            transition: all 0.25s;
        }

        .btn-room:hover {
            background: var(--gold);
            color: var(--navy);
        }

        .rooms-cta {
            text-align: center;
        }

        /* ===== SERVICES ===== */
        .services-section {
            padding: 70px 40px;
            max-width: 1100px;
            margin: auto;
        }

        .services-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .service-card {
            background: white;
            border-radius: 8px;
            padding: 30px 20px;
            text-align: center;
            border: 1px solid rgba(201,168,76,0.15);
            transition: all 0.3s;
        }

        .service-card:hover {
            border-color: var(--gold);
            box-shadow: 0 10px 30px rgba(201,168,76,0.12);
            transform: translateY(-4px);
        }

        .service-icon {
            width: 60px;
            height: 60px;
            background: var(--gold-pale);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
            border: 2px solid rgba(201,168,76,0.3);
        }

        .service-icon i {
            font-size: 22px;
            color: var(--gold);
        }

        .service-card h4 {
            font-family: 'Playfair Display', serif;
            color: var(--navy);
            font-size: 16px;
            margin-bottom: 8px;
        }

        .service-card p {
            font-size: 13px;
            color: var(--text-muted);
            line-height: 1.6;
        }

        /* ===== CONTACT ===== */
        .contact-section {
            background: linear-gradient(135deg, var(--navy) 0%, var(--navy-light) 100%);
            padding: 70px 40px;
        }

        .contact-section .section-header h2 { color: white; }
        .contact-section .section-label { color: var(--gold-light); }

        .contact-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 50px;
            max-width: 900px;
            margin: auto;
            align-items: start;
        }

        .contact-info {
            display: flex;
            flex-direction: column;
            gap: 22px;
        }

        .contact-item {
            display: flex;
            align-items: flex-start;
            gap: 16px;
        }

        .contact-item-icon {
            width: 44px;
            height: 44px;
            background: rgba(201,168,76,0.15);
            border: 1.5px solid var(--gold);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .contact-item-icon i {
            color: var(--gold);
            font-size: 16px;
        }

        .contact-item-text strong {
            display: block;
            color: white;
            font-size: 14px;
            margin-bottom: 3px;
        }

        .contact-item-text span {
            color: rgba(255,255,255,0.55);
            font-size: 13.5px;
        }

        .contact-cta {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 13px 28px;
            background: var(--gold);
            color: var(--navy);
            text-decoration: none;
            border-radius: 4px;
            font-weight: 700;
            font-size: 13px;
            letter-spacing: 1px;
            text-transform: uppercase;
            margin-top: 10px;
            transition: all 0.25s;
        }

        .contact-cta:hover {
            background: var(--gold-light);
            transform: translateY(-2px);
        }

        .contact-decoration {
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(201,168,76,0.2);
            border-radius: 8px;
            padding: 30px;
        }

        .contact-decoration h3 {
            font-family: 'Playfair Display', serif;
            color: white;
            font-size: 22px;
            margin-bottom: 12px;
        }

        .contact-decoration p {
            color: rgba(255,255,255,0.6);
            font-size: 14px;
            line-height: 1.7;
            margin-bottom: 20px;
        }

        .hours-list {
            list-style: none;
        }

        .hours-list li {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid rgba(255,255,255,0.08);
            font-size: 13px;
        }

        .hours-list li span:first-child { color: rgba(255,255,255,0.5); }
        .hours-list li span:last-child  { color: var(--gold); font-weight: 600; }

        /* ===== FOOTER ===== */
        footer {
            background: var(--navy);
            border-top: 2px solid var(--gold);
            padding: 24px 40px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
        }

        .footer-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
        }

        .footer-logo i { color: var(--gold); font-size: 18px; }

        .footer-logo span {
            font-family: 'Playfair Display', serif;
            color: white;
            font-size: 16px;
        }

        footer p {
            font-size: 13px;
            color: rgba(255,255,255,0.4);
        }

        .footer-socials {
            display: flex;
            gap: 12px;
        }

        .footer-socials a {
            width: 34px;
            height: 34px;
            border: 1px solid rgba(201,168,76,0.3);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: rgba(255,255,255,0.5);
            text-decoration: none;
            font-size: 13px;
            transition: all 0.25s;
        }

        .footer-socials a:hover {
            border-color: var(--gold);
            color: var(--gold);
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 900px) {
            .rooms-grid { grid-template-columns: 1fr 1fr; }
            .services-grid { grid-template-columns: 1fr 1fr; }
            .about-grid, .contact-grid { grid-template-columns: 1fr; }
            .about-img::after { display: none; }
        }

        @media (max-width: 600px) {
            .main-nav { padding: 0 16px; }
            .nav-links { display: none; }
            .rooms-grid { grid-template-columns: 1fr; }
            .services-grid { grid-template-columns: 1fr 1fr; }
            .stats-bar { flex-wrap: wrap; }
            .stat-item { min-width: 50%; border-right: none; border-bottom: 1px solid rgba(201,168,76,0.15); }
            .section-block, .services-section, .rooms-section, .contact-section { padding: 50px 20px; }
            footer { flex-direction: column; text-align: center; }
        }
    </style>
</head>
<body>

<% Utilisateur u = (Utilisateur) session.getAttribute("utilisateurConnecte"); %>

<!-- ===== NAVBAR UNIQUE ===== -->
<nav class="main-nav">

    <!-- Logo -->
    <a href="index.jsp" class="nav-logo">
        <i class="fa fa-building-columns"></i>
        <span>Hôtel <em>JACKSON</em></span>
    </a>

    <!-- Liens centraux -->
    <ul class="nav-links">
        <li><a href="index.jsp"><i class="fa fa-house"></i> Accueil</a></li>
        <li><a href="aPropos.jsp"><i class="fa fa-circle-info"></i> À propos</a></li>
        <li><a href="chambres.jsp"><i class="fa fa-bed"></i> Chambres</a></li>
        <li><a href="ReservationServlet"><i class="fa fa-calendar-check"></i> Réservations</a></li>
        <li><a href="contact.jsp"><i class="fa fa-envelope"></i> Contact</a></li>
        <% if(u != null && "admin".equalsIgnoreCase(u.getRole())) { %>
            <li><div class="nav-sep"></div></li>
            <li><a href="gestionAdmin.jsp" class="admin-link"><i class="fa fa-shield-halved"></i> Admin</a></li>
        <% } %>
    </ul>

    <!-- Auth -->
    <div class="nav-auth">
        <% if(u != null) { %>
            <div class="user-greeting">
                <i class="fa fa-user"></i>
                Bonjour, <%= u.getNom() %>
            </div>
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

<!-- ===== BANNIÈRE ===== -->
<div class="banner">
    <div class="banner-overlay"></div>
    <div class="banner-content">
        <span class="banner-tag"><i class="fa fa-star"></i> &nbsp; Bienvenue</span>
        <h1>L'Excellence à Votre <span>Service</span></h1>
        <p>Profitez d'un séjour luxueux, confortable et inoubliable dans notre hôtel d'exception, au cœur d'Haïti.</p>
        <div class="banner-btns">
            <a href="chambres.jsp" class="btn-primary">
                <i class="fa fa-bed"></i> Voir nos chambres
            </a>
            <a href="ReservationServlet" class="btn-secondary">
                <i class="fa fa-calendar-check"></i> Réserver maintenant
            </a>
        </div>
    </div>
</div>

<!-- ===== BANDEAU STATS ===== -->
<div class="stats-bar">
    <div class="stat-item">
        <i class="fa fa-bed"></i>
        <strong>85+</strong>
        <span>Chambres disponibles</span>
    </div>
    <div class="stat-item">
        <i class="fa fa-star"></i>
        <strong>4.9 / 5</strong>
        <span>Satisfaction client</span>
    </div>
    <div class="stat-item">
        <i class="fa fa-calendar"></i>
        <strong>15 ans</strong>
        <span>D'expérience</span>
    </div>
    <div class="stat-item">
        <i class="fa fa-globe"></i>
        <strong>30+</strong>
        <span>Pays représentés</span>
    </div>
</div>

<!-- ===== À PROPOS ===== -->
<div class="section-block">
    <div class="about-grid">
        <div class="about-img">
            <img src="https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=800&q=80" alt="Notre hôtel">
        </div>
        <div class="about-text">
            <div class="section-label"><i class="fa fa-info-circle"></i> &nbsp; À propos de nous</div>
            <h2 style="font-family:'Playfair Display',serif; font-size:32px; color:var(--navy); margin-bottom:16px;">Un hôtel d'exception depuis 2010</h2>
            <p>Depuis plus de 15 ans, nous accueillons nos clients avec un service d'exception mêlant modernité, élégance et chaleur humaine. Notre philosophie : votre confort avant tout.</p>
            <div class="about-features">
                <div class="feature-row"><i class="fa fa-check-circle"></i> Personnel qualifié disponible 24h/24</div>
                <div class="feature-row"><i class="fa fa-check-circle"></i> Cuisine gastronomique et room service</div>
                <div class="feature-row"><i class="fa fa-check-circle"></i> Spa, piscine et salle de sport</div>
                <div class="feature-row"><i class="fa fa-check-circle"></i> Wi-Fi haut débit gratuit partout</div>
                <div class="feature-row"><i class="fa fa-check-circle"></i> Emplacement idéal à Cap-Haïtien</div>
            </div>
            <a href="aPropos.jsp" class="btn-gold">
                <i class="fa fa-arrow-right"></i> En savoir plus
            </a>
        </div>
    </div>
</div>

<!-- ===== NOS CHAMBRES ===== -->
<div class="rooms-section">
    <div class="section-header">
        <div class="section-label"><i class="fa fa-bed"></i> &nbsp; Hébergement</div>
        <h2>Nos Chambres & Suites</h2>
        <div class="section-divider"></div>
    </div>

    <div class="rooms-grid">

        <div class="room-card">
            <div class="room-img-wrap">
                <img src="https://images.unsplash.com/photo-1560185007-cde436f6a4d0?auto=format&fit=crop&w=600&q=80" alt="Chambre Standard">
            </div>
            <div class="room-body">
                <span class="room-badge">Standard</span>
                <h3>Chambre Standard</h3>
                <p>Confort simple et pratique pour un séjour agréable et reposant.</p>
                <div class="room-amenities">
                    <span><i class="fa fa-wifi"></i> Wi-Fi</span>
                    <span><i class="fa fa-snowflake"></i> Clim</span>
                    <span><i class="fa fa-tv"></i> TV</span>
                </div>
                <div class="room-footer">
                    <div class="room-price">$80 <small>/ nuit</small></div>
                    <a href="chambres.jsp" class="btn-room"><i class="fa fa-eye"></i> Voir</a>
                </div>
            </div>
        </div>

        <div class="room-card">
            <div class="room-img-wrap">
                <img src="https://images.unsplash.com/photo-1566665797739-1674de7a421a?auto=format&fit=crop&w=600&q=80" alt="Chambre Deluxe">
            </div>
            <div class="room-body">
                <span class="room-badge">Deluxe</span>
                <h3>Chambre Deluxe</h3>
                <p>Plus spacieuse, avec vue panoramique et équipements premium.</p>
                <div class="room-amenities">
                    <span><i class="fa fa-wifi"></i> Wi-Fi</span>
                    <span><i class="fa fa-bath"></i> Baignoire</span>
                    <span><i class="fa fa-mug-hot"></i> Café</span>
                </div>
                <div class="room-footer">
                    <div class="room-price">$140 <small>/ nuit</small></div>
                    <a href="chambres.jsp" class="btn-room"><i class="fa fa-eye"></i> Voir</a>
                </div>
            </div>
        </div>

        <div class="room-card">
            <div class="room-img-wrap">
                <img src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=600&q=80" alt="Suite Luxe">
            </div>
            <div class="room-body">
                <span class="room-badge" style="background:rgba(201,168,76,0.3);">Suite</span>
                <h3>Suite Royale</h3>
                <p>L'expérience ultime : luxueuse, élégante, avec service personnalisé.</p>
                <div class="room-amenities">
                    <span><i class="fa fa-spa"></i> Spa</span>
                    <span><i class="fa fa-champagne-glasses"></i> Bar</span>
                    <span><i class="fa fa-concierge-bell"></i> Butler</span>
                </div>
                <div class="room-footer">
                    <div class="room-price">$280 <small>/ nuit</small></div>
                    <a href="chambres.jsp" class="btn-room"><i class="fa fa-eye"></i> Voir</a>
                </div>
            </div>
        </div>

    </div>

    <div class="rooms-cta">
        <a href="chambres.jsp" class="btn-gold">
            <i class="fa fa-th-large"></i> Voir toutes nos chambres
        </a>
    </div>
</div>

<!-- ===== SERVICES ===== -->
<div class="services-section">
    <div class="section-header">
        <div class="section-label"><i class="fa fa-concierge-bell"></i> &nbsp; Nos services</div>
        <h2>Ce que nous offrons</h2>
        <div class="section-divider"></div>
    </div>
    <div class="services-grid">
        <div class="service-card">
            <div class="service-icon"><i class="fa fa-utensils"></i></div>
            <h4>Restaurant</h4>
            <p>Cuisine gastronomique locale et internationale, midi et soir.</p>
        </div>
        <div class="service-card">
            <div class="service-icon"><i class="fa fa-spa"></i></div>
            <h4>Spa & Bien-être</h4>
            <p>Massages, soins du visage et espace de détente exclusive.</p>
        </div>
        <div class="service-card">
            <div class="service-icon"><i class="fa fa-swimming-pool"></i></div>
            <h4>Piscine</h4>
            <p>Piscine extérieure chauffée avec bar à poolside.</p>
        </div>
        <div class="service-card">
            <div class="service-icon"><i class="fa fa-car"></i></div>
            <h4>Transfert VIP</h4>
            <p>Service de navette aéroport et chauffeur privé disponible.</p>
        </div>
    </div>
</div>

<!-- ===== CONTACT ===== -->
<div class="contact-section">
    <div class="section-header">
        <div class="section-label"><i class="fa fa-envelope"></i> &nbsp; Contactez-nous</div>
        <h2>Nous sommes à votre écoute</h2>
        <div class="section-divider"></div>
    </div>

    <div class="contact-grid">
        <div class="contact-info">
            <div class="contact-item">
                <div class="contact-item-icon"><i class="fa fa-envelope"></i></div>
                <div class="contact-item-text">
                    <strong>Email</strong>
                    <span>contact@hotelroyal.ht</span>
                </div>
            </div>
            <div class="contact-item">
                <div class="contact-item-icon"><i class="fa fa-phone"></i></div>
                <div class="contact-item-text">
                    <strong>Téléphone</strong>
                    <span>+509 1234 5678</span>
                </div>
            </div>
            <div class="contact-item">
                <div class="contact-item-icon"><i class="fa fa-location-dot"></i></div>
                <div class="contact-item-text">
                    <strong>Adresse</strong>
                    <span>Cap-Haïtien, Haïti</span>
                </div>
            </div>
            <a href="contact.jsp" class="contact-cta">
                <i class="fa fa-paper-plane"></i> Envoyer un message
            </a>
        </div>

        <div class="contact-decoration">
            <h3>Horaires de réception</h3>
            <p>Notre équipe est disponible pour vous accueillir et répondre à toutes vos demandes.</p>
            <ul class="hours-list">
                <li><span>Réception</span><span>24h / 24</span></li>
                <li><span>Restaurant</span><span>07h00 – 23h00</span></li>
                <li><span>Spa</span><span>09h00 – 21h00</span></li>
                <li><span>Piscine</span><span>08h00 – 22h00</span></li>
            </ul>
        </div>
    </div>
</div>

<!-- ===== FOOTER ===== -->
<footer>
    <a href="index.jsp" class="footer-logo">
        <i class="fa fa-building-columns"></i>
        <span>Hôtel Royal</span>
    </a>

    <p>&copy; 2026 Hôtel Royal Booking System — Tous droits réservés</p>

    <div class="footer-socials">
        <a href="#"><i class="fab fa-facebook-f"></i></a>
        <a href="#"><i class="fab fa-instagram"></i></a>
        <a href="#"><i class="fab fa-twitter"></i></a>
        <a href="#"><i class="fab fa-whatsapp"></i></a>
    </div>
</footer>

</body>
</html>
