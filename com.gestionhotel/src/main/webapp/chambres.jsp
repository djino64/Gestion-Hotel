<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.gestionhotel.modele.Utilisateur" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nos Chambres — Hôtel JACKSON</title>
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
            height: 380px;
            background-image: url('https://images.unsplash.com/photo-1584132967334-10e028bd69f7?auto=format&fit=crop&w=1600&q=80');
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
            background: linear-gradient(180deg, rgba(13,27,42,0.5) 0%, rgba(13,27,42,0.85) 100%);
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
            font-size: clamp(36px, 5vw, 56px);
            color: white;
            margin-bottom: 12px;
        }

        .banner h1 span { color: var(--gold-light); }

        .banner p {
            color: rgba(255,255,255,0.7);
            font-size: 16px;
            margin-bottom: 28px;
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
            max-width: 1200px;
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

        /* ===== GRILLE DES CHAMBRES ===== */
        .chambres-section {
            padding: 70px 0 50px;
        }

        .chambres-header {
            text-align: center;
            margin-bottom: 48px;
        }

        .chambres-header h2 {
            font-family: 'Playfair Display', serif;
            font-size: 38px;
            color: var(--navy);
            margin-bottom: 12px;
        }

        .chambres-header h2 span { color: var(--gold); }

        .chambres-header p {
            color: var(--text-muted);
            font-size: 16px;
            max-width: 600px;
            margin: 0 auto;
        }

        .chambres-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
        }

        .chambre-card {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
            transition: all 0.35s ease;
            border: 1px solid rgba(201,168,76,0.15);
        }

        .chambre-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 35px rgba(201,168,76,0.2);
            border-color: var(--gold);
        }

        .chambre-img {
            position: relative;
            height: 240px;
            overflow: hidden;
        }

        .chambre-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .chambre-card:hover .chambre-img img {
            transform: scale(1.05);
        }

        .chambre-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: var(--gold);
            color: var(--navy);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .chambre-info {
            padding: 24px;
        }

        .chambre-info h3 {
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            color: var(--navy);
            margin-bottom: 8px;
        }

        .chambre-desc {
            color: var(--text-muted);
            font-size: 13px;
            line-height: 1.6;
            margin-bottom: 16px;
        }

        .chambre-price {
            font-size: 28px;
            font-weight: 700;
            color: var(--gold);
            margin-bottom: 16px;
        }

        .chambre-price small {
            font-size: 13px;
            font-weight: 400;
            color: var(--text-muted);
        }

        .chambre-features {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 20px;
            padding-bottom: 16px;
            border-bottom: 1px solid #eee;
        }

        .feature {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 12px;
            color: var(--text-muted);
        }

        .feature i {
            color: var(--gold);
            font-size: 12px;
            width: 16px;
        }

        .btn-reserver {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            width: 100%;
            padding: 12px;
            background: var(--gold);
            color: var(--navy);
            text-decoration: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.25s;
            border: none;
            cursor: pointer;
        }

        .btn-reserver:hover {
            background: var(--gold-light);
            transform: translateY(-2px);
        }

        /* ===== SECTION SERVICES RAPIDES ===== */
        .services-quick {
            padding: 60px 0;
            background: white;
            border-radius: 20px;
            margin: 30px 0;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
        }

        .services-quick-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            text-align: center;
        }

        .quick-service {
            padding: 20px;
        }

        .quick-service-icon {
            width: 60px;
            height: 60px;
            background: var(--gold-pale);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
        }

        .quick-service-icon i {
            font-size: 24px;
            color: var(--gold);
        }

        .quick-service h4 {
            font-size: 15px;
            color: var(--navy);
            margin-bottom: 5px;
        }

        .quick-service p {
            font-size: 12px;
            color: var(--text-muted);
        }

        /* ===== SECTION CONTACT ===== */
        .contact-section {
            background: var(--navy);
            margin: 0 -24px;
            padding: 50px 24px;
            margin-bottom: 0;
        }

        .contact-inner {
            max-width: 1200px;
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
        @media (max-width: 1000px) {
            .chambres-grid { grid-template-columns: repeat(2, 1fr); }
            .services-quick-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 768px) {
            .main-nav { padding: 0 16px; }
            .nav-links { display: none; }
            .chambres-grid { grid-template-columns: 1fr; }
            .services-quick-grid { grid-template-columns: 1fr; }
            .contact-inner { grid-template-columns: 1fr; text-align: center; }
            .contact-rows { align-items: center; }
            .contact-row { justify-content: center; }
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
        <li><a href="aPropos.jsp"><i class="fa fa-circle-info"></i> À propos</a></li>
        <li><a href="chambres.jsp" class="active"><i class="fa fa-bed"></i> Chambres</a></li>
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
        <span class="banner-tag"><i class="fa fa-bed"></i> &nbsp; Confort & Élégance</span>
        <h1>Nos <span>Chambres</span></h1>
        <p>Découvrez notre sélection d'hébergements d'exception, alliant confort moderne et élégance intemporelle</p>
        <a href="index.jsp" class="btn-banner-back">
            <i class="fa fa-arrow-left"></i> Retour à l'accueil
        </a>
    </div>
</div>

<!-- ===== CONTENU PRINCIPAL ===== -->
<div class="content">

    <!-- SECTION CHAMBRES -->
    <div class="chambres-section">
        <div class="chambres-header">
            <span class="section-label"><i class="fa fa-star"></i> &nbsp; Sélectionnez votre espace</span>
            <h2>Des chambres pensées pour <span>vous</span></h2>
            <div class="section-divider" style="margin: 0 auto 20px auto;"></div>
            <p>Chaque chambre a été conçue pour vous offrir une expérience unique, alliant fonctionnalité et raffinement.</p>
        </div>

        <div class="chambres-grid">
            <!-- Chambre Standard -->
            <div class="chambre-card">
                <div class="chambre-img">
                    <img src="https://images.unsplash.com/photo-1560185007-cde436f6a4d0?auto=format&fit=crop&w=800&q=80" alt="Chambre Standard">
                    <div class="chambre-badge">Populaire</div>
                </div>
                <div class="chambre-info">
                    <h3>Chambre Standard</h3>
                    <p class="chambre-desc">Confort simple et élégant pour un séjour agréable. Idéale pour les voyageurs d'affaires ou les courts séjours.</p>
                    <div class="chambre-price">50$ <small>/nuit</small></div>
                    <div class="chambre-features">
                        <span class="feature"><i class="fa fa-expand"></i> 20 m²</span>
                        <span class="feature"><i class="fa fa-bed"></i> 1 lit double</span>
                        <span class="feature"><i class="fa fa-user"></i> 2 pers.</span>
                        <span class="feature"><i class="fa fa-wifi"></i> Wi-Fi</span>
                        <span class="feature"><i class="fa fa-snowflake"></i> Clim</span>
                    </div>
                    <a href="ReservationServlet?type=standard" class="btn-reserver">
                        <i class="fa fa-calendar-check"></i> Réserver
                    </a>
                </div>
            </div>

            <!-- Chambre Deluxe -->
            <div class="chambre-card">
                <div class="chambre-img">
                    <img src="https://images.unsplash.com/photo-1566665797739-1674de7a421a?auto=format&fit=crop&w=800&q=80" alt="Chambre Deluxe">
                    <div class="chambre-badge">Recommandé</div>
                </div>
                <div class="chambre-info">
                    <h3>Chambre Deluxe</h3>
                    <p class="chambre-desc">Spacieuse et lumineuse, équipée de tout le confort moderne pour un séjour inoubliable.</p>
                    <div class="chambre-price">90$ <small>/nuit</small></div>
                    <div class="chambre-features">
                        <span class="feature"><i class="fa fa-expand"></i> 30 m²</span>
                        <span class="feature"><i class="fa fa-bed"></i> 2 lits simples</span>
                        <span class="feature"><i class="fa fa-user"></i> 3 pers.</span>
                        <span class="feature"><i class="fa fa-wifi"></i> Wi-Fi</span>
                        <span class="feature"><i class="fa fa-tv"></i> TV</span>
                        <span class="feature"><i class="fa fa-snowflake"></i> Clim</span>
                    </div>
                    <a href="ReservationServlet?type=deluxe" class="btn-reserver">
                        <i class="fa fa-calendar-check"></i> Réserver
                    </a>
                </div>
            </div>

            <!-- Suite Royale -->
            <div class="chambre-card">
                <div class="chambre-img">
                    <img src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80" alt="Suite Royale">
                    <div class="chambre-badge">Luxe</div>
                </div>
                <div class="chambre-info">
                    <h3>Suite Royale</h3>
                    <p class="chambre-desc">L'expérience ultime : vue panoramique, salon privé et prestations exclusives pour un séjour d'exception.</p>
                    <div class="chambre-price">150$ <small>/nuit</small></div>
                    <div class="chambre-features">
                        <span class="feature"><i class="fa fa-expand"></i> 50 m²</span>
                        <span class="feature"><i class="fa fa-bed"></i> 1 lit king</span>
                        <span class="feature"><i class="fa fa-user"></i> 4 pers.</span>
                        <span class="feature"><i class="fa fa-wifi"></i> Wi-Fi</span>
                        <span class="feature"><i class="fa fa-hot-tub"></i> Jacuzzi</span>
                        <span class="feature"><i class="fa fa-star"></i> Premium</span>
                    </div>
                    <a href="ReservationServlet?type=suite" class="btn-reserver">
                        <i class="fa fa-calendar-check"></i> Réserver
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- SERVICES RAPIDES -->
    <div class="services-quick">
        <div class="services-quick-grid">
            <div class="quick-service">
                <div class="quick-service-icon"><i class="fa fa-wifi"></i></div>
                <h4>Wi-Fi Haut Débit</h4>
                <p>Connexion fibre optique gratuite</p>
            </div>
            <div class="quick-service">
                <div class="quick-service-icon"><i class="fa fa-utensils"></i></div>
                <h4>Petit-déjeuner</h4>
                <p>Buffet inclus chaque matin</p>
            </div>
            <div class="quick-service">
                <div class="quick-service-icon"><i class="fa fa-clock"></i></div>
                <h4>Check-in 24h/24</h4>
                <p>Arrivez à l'heure que vous voulez</p>
            </div>
            <div class="quick-service">
                <div class="quick-service-icon"><i class="fa fa-headset"></i></div>
                <h4>Support Client</h4>
                <p>Assistance 7j/7, 24h/24</p>
            </div>
        </div>
    </div>

</div>

<!-- SECTION CONTACT (pleine largeur) -->
<div class="contact-section">
    <div class="contact-inner">
        <div>
            <div class="contact-info-title">
                <span class="section-label"><i class="fa fa-envelope"></i> &nbsp; Besoin d'aide ?</span>
                <h2>Une question sur nos chambres ?</h2>
            </div>
            <div class="contact-rows">
                <div class="contact-row">
                    <div class="contact-row-icon"><i class="fa fa-envelope"></i></div>
                    <div class="contact-row-text">
                        <strong>Email</strong>
                        <span>reservation@hotelroyal.ht</span>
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
                    <div class="contact-row-icon"><i class="fa fa-whatsapp"></i></div>
                    <div class="contact-row-text">
                        <strong>WhatsApp</strong>
                        <span>+509 4116 9533</span>
                    </div>
                </div>
            </div>
        </div>
        <a href="contact.jsp" class="btn-contact">
            <i class="fa fa-paper-plane"></i> Nous contacter
        </a>
    </div>
</div>

<!-- ===== FOOTER ===== -->
<footer>
    <a href="index.jsp" class="footer-logo">
        <i class="fa fa-building-columns"></i>
        <span>Hôtel JACKSON</span>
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