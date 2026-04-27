<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.gestionhotel.modele.Utilisateur" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>À propos — Hôtel JACKSON</title>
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

        /* ===== NAVBAR ===== */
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
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            transition: color 0.25s, background 0.25s;
            border-bottom: 3px solid transparent;
        }

        .nav-links a i { font-size: 12px; color: var(--gold); }

        .nav-links a:hover,
        .nav-links a.active {
            color: var(--gold-light);
            border-bottom-color: var(--gold);
            background: rgba(201,168,76,0.08);
        }

        .nav-links a.admin-link { color: var(--gold); }

        .nav-sep { width: 1px; height: 26px; background: rgba(201,168,76,0.3); margin: 0 8px; }

        .nav-auth { display: flex; align-items: center; gap: 10px; }

        .user-greeting {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--gold-light);
            font-size: 13px;
            font-weight: 600;
        }

        .user-avatar {
            width: 30px; height: 30px;
            background: var(--gold);
            color: var(--navy);
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 13px;
        }

        .btn-nav {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 8px 18px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 700;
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

        .btn-nav-outline:hover { background: var(--gold); color: var(--navy); }

        .btn-nav-fill {
            background: var(--gold);
            color: var(--navy);
            border: 1.5px solid var(--gold);
        }

        .btn-nav-fill:hover { background: var(--gold-light); }

        .btn-nav-danger {
            border: 1.5px solid rgba(255,255,255,0.3);
            color: rgba(255,255,255,0.75);
            background: transparent;
        }

        .btn-nav-danger:hover { background: rgba(255,255,255,0.1); color: white; }

        /* ===== BANNIÈRE ===== */
        .banner {
            position: relative;
            height: 340px;
            background-image: url('https://images.unsplash.com/photo-1501117716987-c8e0b6a1f0c8?auto=format&fit=crop&w=1600&q=80');
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
        }

        .banner::before {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(180deg, rgba(13,27,42,0.5) 0%, rgba(13,27,42,0.82) 100%);
        }

        .banner-content {
            position: relative;
            z-index: 2;
            animation: fadeUp 0.7s ease both;
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(24px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        .banner-tag {
            display: inline-block;
            background: var(--gold);
            color: var(--navy);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
            padding: 5px 14px;
            border-radius: 2px;
            margin-bottom: 14px;
        }

        .banner h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(30px, 4vw, 50px);
            color: white;
            margin-bottom: 10px;
        }

        .banner h1 span { color: var(--gold-light); }

        .banner p {
            color: rgba(255,255,255,0.65);
            font-size: 15px;
            margin-bottom: 24px;
        }

        .btn-banner-back {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 11px 24px;
            border: 1.5px solid rgba(255,255,255,0.5);
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.5px;
            transition: all 0.25s;
        }

        .btn-banner-back:hover {
            border-color: var(--gold);
            color: var(--gold-light);
        }

        /* ===== LAYOUT GÉNÉRAL ===== */
        .content {
            max-width: 1060px;
            margin: 0 auto;
            padding: 0 24px;
        }

        /* ===== SECTION HELPER ===== */
        .section-label {
            display: inline-block;
            font-size: 11px;
            letter-spacing: 3px;
            text-transform: uppercase;
            color: var(--gold);
            font-weight: 700;
            margin-bottom: 8px;
        }

        .section-divider {
            width: 50px;
            height: 3px;
            background: var(--gold);
            margin-bottom: 24px;
        }

        /* ===== SECTION HISTOIRE ===== */
        .histoire-section {
            padding: 70px 0 50px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
        }

        .histoire-text h2 {
            font-family: 'Playfair Display', serif;
            font-size: 34px;
            color: var(--navy);
            margin-bottom: 18px;
            line-height: 1.2;
        }

        .histoire-text h2 span { color: var(--gold); }

        .histoire-text p {
            font-size: 15px;
            line-height: 1.85;
            color: var(--text-muted);
            margin-bottom: 16px;
        }

        .timeline {
            display: flex;
            flex-direction: column;
            gap: 14px;
            margin-top: 10px;
        }

        .timeline-item {
            display: flex;
            align-items: flex-start;
            gap: 14px;
        }

        .timeline-dot {
            width: 36px;
            height: 36px;
            background: var(--gold-pale);
            border: 2px solid var(--gold);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .timeline-dot i { color: var(--gold); font-size: 13px; }

        .timeline-text strong {
            display: block;
            font-size: 14px;
            color: var(--navy);
            margin-bottom: 2px;
        }

        .timeline-text span {
            font-size: 13px;
            color: var(--text-muted);
        }

        .histoire-img {
            position: relative;
            border-radius: 10px;
            overflow: hidden;
        }

        .histoire-img img {
            width: 100%;
            height: 420px;
            object-fit: cover;
            border-radius: 10px;
            display: block;
        }

        .histoire-img::after {
            content: "";
            position: absolute;
            bottom: -14px;
            right: -14px;
            width: 75%;
            height: 75%;
            border: 3px solid var(--gold);
            border-radius: 10px;
            z-index: -1;
        }

        /* ===== SECTION MISSION + VALEURS ===== */
        .mission-section {
            padding: 60px 0;
            background: var(--navy);
            margin: 0 -24px;
            padding-left: 24px;
            padding-right: 24px;
        }

        .mission-inner {
            max-width: 1060px;
            margin: auto;
        }

        .mission-header {
            text-align: center;
            margin-bottom: 44px;
        }

        .mission-header .section-label { color: var(--gold-light); }

        .mission-header h2 {
            font-family: 'Playfair Display', serif;
            font-size: 34px;
            color: white;
            margin-bottom: 12px;
        }

        .mission-header p {
            color: rgba(255,255,255,0.55);
            font-size: 15px;
            max-width: 580px;
            margin: auto;
            line-height: 1.7;
        }

        .mission-divider {
            width: 50px;
            height: 3px;
            background: var(--gold);
            margin: 14px auto 0;
        }

        .valeurs-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .valeur-card {
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(201,168,76,0.15);
            border-radius: 10px;
            padding: 28px 24px;
            text-align: center;
            transition: all 0.3s;
        }

        .valeur-card:hover {
            border-color: rgba(201,168,76,0.45);
            background: rgba(201,168,76,0.06);
            transform: translateY(-5px);
        }

        .valeur-icon {
            width: 58px;
            height: 58px;
            background: rgba(201,168,76,0.12);
            border: 1.5px solid rgba(201,168,76,0.3);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
        }

        .valeur-icon i { color: var(--gold); font-size: 22px; }

        .valeur-card h4 {
            font-family: 'Playfair Display', serif;
            color: white;
            font-size: 17px;
            margin-bottom: 9px;
        }

        .valeur-card p {
            color: rgba(255,255,255,0.5);
            font-size: 13.5px;
            line-height: 1.65;
        }

        /* ===== SECTION SERVICES ===== */
        .services-section {
            padding: 70px 0 50px;
        }

        .services-header {
            margin-bottom: 36px;
        }

        .services-header h2 {
            font-family: 'Playfair Display', serif;
            font-size: 32px;
            color: var(--navy);
            margin-bottom: 6px;
        }

        .services-list {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 14px;
        }

        .service-item {
            display: flex;
            align-items: center;
            gap: 14px;
            background: white;
            border: 1px solid rgba(201,168,76,0.15);
            border-radius: 8px;
            padding: 18px 20px;
            transition: all 0.25s;
        }

        .service-item:hover {
            border-color: var(--gold);
            box-shadow: 0 6px 20px rgba(201,168,76,0.1);
            transform: translateX(4px);
        }

        .service-item-icon {
            width: 42px;
            height: 42px;
            background: var(--gold-pale);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .service-item-icon i { color: var(--gold); font-size: 16px; }

        .service-item-text strong {
            display: block;
            font-size: 14.5px;
            color: var(--navy);
            margin-bottom: 3px;
        }

        .service-item-text span {
            font-size: 13px;
            color: var(--text-muted);
        }

        /* ===== SECTION ÉQUIPE ===== */
        .team-section {
            padding: 20px 0 70px;
        }

        .team-header {
            margin-bottom: 36px;
        }

        .team-header h2 {
            font-family: 'Playfair Display', serif;
            font-size: 32px;
            color: var(--navy);
            margin-bottom: 6px;
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .team-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            border: 1px solid rgba(201,168,76,0.12);
            text-align: center;
            transition: all 0.3s;
        }

        .team-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 14px 36px rgba(201,168,76,0.14);
            border-color: rgba(201,168,76,0.35);
        }

        .team-card-top {
            background: linear-gradient(135deg, var(--navy) 0%, var(--navy-light) 100%);
            padding: 32px 20px 20px;
        }

        .team-avatar {
            width: 80px;
            height: 80px;
            background: rgba(201,168,76,0.15);
            border: 3px solid var(--gold);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 14px;
        }

        .team-avatar i { color: var(--gold); font-size: 30px; }

        .team-card-top h4 {
            font-family: 'Playfair Display', serif;
            color: white;
            font-size: 17px;
            margin-bottom: 4px;
        }

        .team-role {
            display: inline-block;
            background: rgba(201,168,76,0.2);
            color: var(--gold-light);
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            padding: 4px 12px;
            border-radius: 2px;
        }

        .team-card-bottom {
            padding: 18px 20px;
        }

        .team-card-bottom p {
            font-size: 13.5px;
            color: var(--text-muted);
            line-height: 1.6;
            margin-bottom: 14px;
        }

        .team-socials {
            display: flex;
            justify-content: center;
            gap: 10px;
        }

        .team-socials a {
            width: 32px;
            height: 32px;
            border: 1px solid rgba(201,168,76,0.3);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-muted);
            text-decoration: none;
            font-size: 12px;
            transition: all 0.2s;
        }

        .team-socials a:hover {
            border-color: var(--gold);
            color: var(--gold);
        }

        /* ===== SECTION CONTACT ===== */
        .contact-section {
            background: var(--navy);
            margin: 0 -24px;
            padding: 50px 24px;
            margin-bottom: 0;
        }

        .contact-inner {
            max-width: 1060px;
            margin: auto;
            display: grid;
            grid-template-columns: 1fr auto;
            gap: 50px;
            align-items: center;
        }

        .contact-info-title .section-label { color: var(--gold-light); }

        .contact-info-title h2 {
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            color: white;
            margin-bottom: 20px;
        }

        .contact-rows {
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .contact-row {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .contact-row-icon {
            width: 40px;
            height: 40px;
            background: rgba(201,168,76,0.12);
            border: 1px solid rgba(201,168,76,0.3);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .contact-row-icon i { color: var(--gold); font-size: 14px; }

        .contact-row-text strong {
            display: block;
            font-size: 13px;
            color: rgba(255,255,255,0.5);
            margin-bottom: 2px;
        }

        .contact-row-text span {
            font-size: 14.5px;
            color: white;
        }

        .btn-contact {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            padding: 14px 30px;
            background: var(--gold);
            color: var(--navy);
            text-decoration: none;
            border-radius: 6px;
            font-weight: 700;
            font-size: 14px;
            letter-spacing: 1px;
            text-transform: uppercase;
            transition: all 0.25s;
            white-space: nowrap;
            align-self: center;
        }

        .btn-contact:hover {
            background: var(--gold-light);
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(201,168,76,0.3);
        }

        /* ===== FOOTER ===== */
        footer {
            background: var(--navy);
            border-top: 2px solid var(--gold);
            padding: 20px 40px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
        }

        .footer-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
        }

        .footer-logo i { color: var(--gold); font-size: 16px; }

        .footer-logo span {
            font-family: 'Playfair Display', serif;
            color: white;
            font-size: 15px;
        }

        footer p { font-size: 12px; color: rgba(255,255,255,0.35); }

        .footer-socials { display: flex; gap: 10px; }

        .footer-socials a {
            width: 32px; height: 32px;
            border: 1px solid rgba(201,168,76,0.3);
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            color: rgba(255,255,255,0.4);
            text-decoration: none; font-size: 12px;
            transition: all 0.25s;
        }

        .footer-socials a:hover { border-color: var(--gold); color: var(--gold); }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 900px) {
            .histoire-section { grid-template-columns: 1fr; }
            .histoire-img { order: -1; }
            .histoire-img::after { display: none; }
            .valeurs-grid { grid-template-columns: 1fr 1fr; }
            .team-grid { grid-template-columns: 1fr 1fr; }
            .services-list { grid-template-columns: 1fr; }
            .contact-inner { grid-template-columns: 1fr; }
        }

        @media (max-width: 600px) {
            .main-nav { padding: 0 16px; }
            .nav-links { display: none; }
            .valeurs-grid { grid-template-columns: 1fr; }
            .team-grid { grid-template-columns: 1fr; }
            .content { padding: 0 16px; }
            footer { flex-direction: column; text-align: center; }
        }
    </style>
</head>
<body>

<%
    Utilisateur u = (Utilisateur) session.getAttribute("utilisateurConnecte");
%>

<!-- ===== NAVBAR ===== -->
<nav class="main-nav">
    <a href="index.jsp" class="nav-logo">
        <i class="fa fa-building-columns"></i>
        <span>Hôtel <em>JACKSON</em></span>
    </a>

    <ul class="nav-links">
        <li><a href="index.jsp"><i class="fa fa-house"></i> Accueil</a></li>
        <li><a href="aPropos.jsp" class="active"><i class="fa fa-circle-info"></i> À propos</a></li>
        <li><a href="chambres.jsp"><i class="fa fa-bed"></i> Chambres</a></li>
        <li><a href="ReservationServlet"><i class="fa fa-calendar-check"></i> Réservations</a></li>
        <li><a href="contact.jsp"><i class="fa fa-envelope"></i> Contact</a></li>
        <% if(u != null && "admin".equalsIgnoreCase(u.getRole())) { %>
            <li><div class="nav-sep"></div></li>
            <li><a href="gestionAdmin.jsp" class="admin-link"><i class="fa fa-shield-halved"></i> Admin</a></li>
        <% } %>
    </ul>

    <div class="nav-auth">
        <% if(u != null) { %>
            <div class="user-greeting">
                <div class="user-avatar"><i class="fa fa-user" style="font-size:12px;"></i></div>
                <%= u.getNom() %>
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
    <div class="banner-content">
        <span class="banner-tag"><i class="fa fa-circle-info"></i> &nbsp; Notre histoire</span>
        <h1>À propos de <span>l'Hôtel Royal</span></h1>
        <p>Découvrez notre histoire, notre mission et notre équipe passionnée</p>
        <a href="index.jsp" class="btn-banner-back">
            <i class="fa fa-arrow-left"></i> Retour à l'accueil
        </a>
    </div>
</div>

<!-- ===== CONTENU ===== -->
<div class="content">

    <!-- SECTION HISTOIRE -->
    <div class="histoire-section">
        <div class="histoire-text">
            <span class="section-label"><i class="fa fa-clock-rotate-left"></i> &nbsp; Depuis 2010</span>
            <h2>Notre <span>Histoire</span></h2>
            <div class="section-divider"></div>
            <p>Depuis 2010, notre hôtel accueille des voyageurs du monde entier avec une seule priorité : offrir un séjour inoubliable. Nous avons bâti notre réputation sur la qualité de nos services et la satisfaction inconditionnelle de nos clients.</p>
            <p>Né d'une vision simple — allier modernité et chaleur humaine — l'Hôtel Royal est aujourd'hui une référence de l'hospitalité en Haïti.</p>

            <div class="timeline">
                <div class="timeline-item">
                    <div class="timeline-dot"><i class="fa fa-flag"></i></div>
                    <div class="timeline-text">
                        <strong>2010 — Ouverture</strong>
                        <span>Lancement de l'Hôtel Royal à Cap-Haïtien avec 20 chambres.</span>
                    </div>
                </div>
                <div class="timeline-item">
                    <div class="timeline-dot"><i class="fa fa-star"></i></div>
                    <div class="timeline-text">
                        <strong>2015 — Extension</strong>
                        <span>Ajout du spa, de la piscine et du restaurant gastronomique.</span>
                    </div>
                </div>
                <div class="timeline-item">
                    <div class="timeline-dot"><i class="fa fa-trophy"></i></div>
                    <div class="timeline-text">
                        <strong>2022 — Distinction</strong>
                        <span>Élu meilleur hôtel de la région pendant 3 années consécutives.</span>
                    </div>
                </div>
                <div class="timeline-item">
                    <div class="timeline-dot"><i class="fa fa-globe"></i></div>
                    <div class="timeline-text">
                        <strong>2026 — Aujourd'hui</strong>
                        <span>85 chambres, 30+ pays représentés, 15 ans d'excellence.</span>
                    </div>
                </div>
            </div>
        </div>

        <div class="histoire-img">
            <img src="https://images.unsplash.com/photo-1501117716987-c8e0b6a1f0c8?auto=format&fit=crop&w=800&q=80" alt="Notre hôtel">
        </div>
    </div>

</div>

<!-- SECTION MISSION & VALEURS (pleine largeur navy) -->
<div class="mission-section">
    <div class="mission-inner">
        <div class="mission-header">
            <span class="section-label"><i class="fa fa-bullseye"></i> &nbsp; Notre mission</span>
            <h2>Ce en quoi nous croyons</h2>
            <p>Notre mission est de proposer un environnement confortable, sécurisé et moderne, où chaque client se sent comme chez lui.</p>
            <div class="mission-divider"></div>
        </div>

        <div class="valeurs-grid">
            <div class="valeur-card">
                <div class="valeur-icon"><i class="fa fa-heart"></i></div>
                <h4>Excellence</h4>
                <p>Chaque détail compte. Nous visons la perfection dans chaque interaction avec nos clients.</p>
            </div>
            <div class="valeur-card">
                <div class="valeur-icon"><i class="fa fa-handshake"></i></div>
                <h4>Hospitalité</h4>
                <p>La chaleur humaine est au cœur de notre philosophie. Vous êtes notre priorité absolue.</p>
            </div>
            <div class="valeur-card">
                <div class="valeur-icon"><i class="fa fa-leaf"></i></div>
                <h4>Responsabilité</h4>
                <p>Engagés pour un tourisme durable, nous respectons notre environnement et notre communauté.</p>
            </div>
        </div>
    </div>
</div>

<div class="content">

    <!-- SECTION SERVICES -->
    <div class="services-section">
        <div class="services-header">
            <span class="section-label"><i class="fa fa-concierge-bell"></i> &nbsp; Ce que nous offrons</span>
            <h2>Nos Services</h2>
            <div class="section-divider"></div>
        </div>
        <div class="services-list">
            <div class="service-item">
                <div class="service-item-icon"><i class="fa fa-bed"></i></div>
                <div class="service-item-text">
                    <strong>Chambres modernes & équipées</strong>
                    <span>85 chambres alliant confort contemporain et élégance haïtienne.</span>
                </div>
            </div>
            <div class="service-item">
                <div class="service-item-icon"><i class="fa fa-wifi"></i></div>
                <div class="service-item-text">
                    <strong>Wi-Fi haut débit gratuit</strong>
                    <span>Connexion fibre optique dans toutes les chambres et espaces communs.</span>
                </div>
            </div>
            <div class="service-item">
                <div class="service-item-icon"><i class="fa fa-mug-hot"></i></div>
                <div class="service-item-text">
                    <strong>Petit-déjeuner inclus</strong>
                    <span>Buffet gastronomique avec produits locaux frais chaque matin.</span>
                </div>
            </div>
            <div class="service-item">
                <div class="service-item-icon"><i class="fa fa-calendar-check"></i></div>
                <div class="service-item-text">
                    <strong>Réservation en ligne</strong>
                    <span>Réservez et gérez vos séjours facilement depuis votre espace personnel.</span>
                </div>
            </div>
            <div class="service-item">
                <div class="service-item-icon"><i class="fa fa-headset"></i></div>
                <div class="service-item-text">
                    <strong>Support 24h/24, 7j/7</strong>
                    <span>Notre équipe est disponible à toute heure pour répondre à vos besoins.</span>
                </div>
            </div>
            <div class="service-item">
                <div class="service-item-icon"><i class="fa fa-spa"></i></div>
                <div class="service-item-text">
                    <strong>Spa & Bien-être</strong>
                    <span>Massages, soins du visage et espace détente pour vous ressourcer.</span>
                </div>
            </div>
        </div>
    </div>

    <!-- SECTION ÉQUIPE -->
    <div class="team-section">
        <div class="team-header">
            <span class="section-label"><i class="fa fa-users"></i> &nbsp; Les visages de l'hôtel</span>
            <h2>Notre Équipe</h2>
            <div class="section-divider"></div>
        </div>
        <div class="team-grid">

            <div class="team-card">
                <div class="team-card-top">
                    <div class="team-avatar"><i class="fa fa-user-tie"></i></div>
                    <h4>Kensley TOUSSAINT</h4>
                    <span class="team-role">Directeur Général</span>
                </div>
                <div class="team-card-bottom">
                    <p>Visionnaire passionné, Kensley dirige l'Hôtel Royal depuis sa fondation avec rigueur et bienveillance.</p>
                    <div class="team-socials">
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#"><i class="fa fa-envelope"></i></a>
                    </div>
                </div>
            </div>

            <div class="team-card">
                <div class="team-card-top">
                    <div class="team-avatar"><i class="fa fa-user"></i></div>
                    <h4>Rood-Kendjino DEMARAIS</h4>
                    <span class="team-role">Responsable Réception</span>
                </div>
                <div class="team-card-bottom">
                    <p>Premier visage de l'hôtel, Rood-Kendjino accueille chaque client avec sourire et professionnalisme.</p>
                    <div class="team-socials">
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#"><i class="fa fa-envelope"></i></a>
                    </div>
                </div>
            </div>

            <div class="team-card">
                <div class="team-card-top">
                    <div class="team-avatar"><i class="fa fa-user"></i></div>
                    <h4>Pierre Jean ROSLY</h4>
                    <span class="team-role">Chef Concierge</span>
                </div>
                <div class="team-card-bottom">
                    <p>Expert local, Pierre Jean guide nos clients vers les meilleures expériences de la région.</p>
                    <div class="team-socials">
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#"><i class="fa fa-envelope"></i></a>
                    </div>
                </div>
            </div>

        </div>
    </div>

</div>

<!-- SECTION CONTACT (pleine largeur) -->
<div class="contact-section">
    <div class="contact-inner">
        <div>
            <div class="contact-info-title">
                <span class="section-label"><i class="fa fa-envelope"></i> &nbsp; Contactez-nous</span>
                <h2>Nous sommes là pour vous</h2>
            </div>
            <div class="contact-rows">
                <div class="contact-row">
                    <div class="contact-row-icon"><i class="fa fa-envelope"></i></div>
                    <div class="contact-row-text">
                        <strong>Email</strong>
                        <span>contact@hotelroyal.ht</span>
                    </div>
                </div>
                <div class="contact-row">
                    <div class="contact-row-icon"><i class="fa fa-phone"></i></div>
                    <div class="contact-row-text">
                        <strong>Téléphone</strong>
                        <span>+509 4116 9533</span>
                    </div>
                </div>
                <div class="contact-row">
                    <div class="contact-row-icon"><i class="fa fa-location-dot"></i></div>
                    <div class="contact-row-text">
                        <strong>Adresse</strong>
                        <span>Cap-Haïtien, Haïti</span>
                    </div>
                </div>
            </div>
        </div>
        <a href="contact.jsp" class="btn-contact">
            <i class="fa fa-paper-plane"></i> Envoyer un message
        </a>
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
