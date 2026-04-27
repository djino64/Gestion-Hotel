<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionhotel.modele.Utilisateur" %>
<%@ page import="com.gestionhotel.modele.Chambre" %>
<%@ page import="com.gestionhotel.modele.Reservation" %>
<%@ page import="com.gestionhotel.dao.ChambreDAO" %>
<%@ page import="com.gestionhotel.dao.ReservationDAO" %>
<%@ page import="com.gestionhotel.dao.UtilisateurDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="java.time.LocalDate" %>

<%
    Utilisateur u = (Utilisateur) session.getAttribute("utilisateurConnecte");
    if (u == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    boolean isAdmin = "admin".equalsIgnoreCase(u.getRole());
    
    // Initialisation des DAO
    ChambreDAO chambreDAO = new ChambreDAO();
    ReservationDAO reservationDAO = new ReservationDAO();
    UtilisateurDAO utilisateurDAO = new UtilisateurDAO();
    
    // Récupération des données pour le dashboard
    List<Chambre> toutesChambres = chambreDAO.listerToutes();
    List<Chambre> chambresDisponibles = chambreDAO.listerDisponibles();
    List<Chambre> chambresNonDisponibles = chambreDAO.listerNonDisponibles();
    
    List<Reservation> reservationsActives = reservationDAO.listerActives();
    List<Reservation> reservationsUtilisateur = reservationDAO.listerParUtilisateur(u.getId());
    
    // Calculs financiers
    double totalSemaine = reservationDAO.calculerTotalSemaine();
    double totalMois = reservationDAO.calculerTotalMois();
    int nbReservationsSemaine = reservationDAO.compterReservationsSemaine();
    int nbReservationsMois = reservationDAO.compterReservationsMois();
    
    // Liste des utilisateurs pour l'admin
    List<Utilisateur> tousUtilisateurs = null;
    if (isAdmin) {
        tousUtilisateurs = utilisateurDAO.listerTous();
    }
    
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard — Hôtel Royal</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Nunito:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --navy:        #0b1929;
            --navy-mid:    #112240;
            --navy-card:   #162d4a;
            --navy-hover:  #1e3a5f;
            --navy-border: #1f3d5e;
            --gold:        #c9a84c;
            --gold-light:  #e8c97a;
            --gold-pale:   rgba(201,168,76,0.12);
            --white:       #ffffff;
            --text-primary: #e8e0cc;
            --text-muted:  #7a96b8;
            --text-dim:    #4a6882;
            --sidebar-w:   260px;
            --topbar-h:    62px;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Nunito', sans-serif;
            background: var(--navy);
            color: var(--text-primary);
            min-height: 100vh;
            display: flex;
        }

        /* ===== SIDEBAR ===== */
        .sidebar {
            width: var(--sidebar-w);
            background: var(--navy-mid);
            border-right: 1px solid var(--navy-border);
            display: flex;
            flex-direction: column;
            position: fixed;
            top: 0; left: 0; bottom: 0;
            z-index: 200;
        }

        .sidebar-logo {
            padding: 20px 20px 18px;
            border-bottom: 1px solid var(--navy-border);
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }
        .logo-icon {
            width: 40px; height: 40px;
            background: var(--gold);
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
        }
        .logo-icon i { color: var(--navy-mid); font-size: 18px; }
        .logo-text strong {
            display: block;
            font-family: 'Playfair Display', serif;
            font-size: 16px;
            color: var(--white);
        }
        .logo-text span {
            font-size: 10px;
            color: var(--gold);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .sidebar-nav {
            flex: 1;
            padding: 16px 0;
            overflow-y: auto;
        }

        .nav-section-label {
            font-size: 10px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--text-dim);
            padding: 8px 20px 4px;
            margin-top: 8px;
        }

        .nav-item {
            display: flex;
            align-items: center;
            gap: 11px;
            padding: 10px 20px;
            color: var(--text-muted);
            text-decoration: none;
            font-size: 13.5px;
            font-weight: 600;
            border-left: 3px solid transparent;
            transition: all 0.2s;
        }
        .nav-item i {
            width: 20px;
            font-size: 14px;
            color: var(--text-dim);
        }
        .nav-item:hover {
            background: var(--gold-pale);
            color: var(--gold-light);
            border-left-color: var(--gold);
        }
        .nav-item.active {
            background: var(--gold-pale);
            color: var(--gold);
            border-left-color: var(--gold);
        }
        .nav-item.active i { color: var(--gold); }

        .nav-badge {
            margin-left: auto;
            background: var(--gold);
            color: var(--navy-mid);
            font-size: 10px;
            padding: 2px 8px;
            border-radius: 12px;
        }

        .sidebar-user {
            padding: 16px 20px;
            border-top: 1px solid var(--navy-border);
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .user-avatar {
            width: 40px; height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--gold), #7a5c0a);
            display: flex; align-items: center; justify-content: center;
            font-weight: 700;
            color: var(--navy-mid);
        }
        .user-info strong {
            display: block;
            font-size: 13px;
            color: var(--text-primary);
        }
        .user-info span {
            font-size: 11px;
            color: var(--gold);
        }

        /* ===== MAIN LAYOUT ===== */
        .main-wrap {
            margin-left: var(--sidebar-w);
            flex: 1;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* ===== TOPBAR ===== */
        .topbar {
            height: var(--topbar-h);
            background: var(--navy-mid);
            border-bottom: 1px solid var(--navy-border);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 28px;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .topbar-left .current { 
            color: var(--text-primary); 
            font-weight: 600; 
            font-size: 14px;
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .topbar-time {
            font-size: 12px;
            color: var(--text-dim);
            display: flex; align-items: center; gap: 6px;
        }
        .topbar-time i { color: var(--gold); }

        .btn-logout {
            display: flex; align-items: center; gap: 6px;
            padding: 7px 14px;
            background: transparent;
            border: 1px solid rgba(231,76,60,0.35);
            border-radius: 7px;
            color: #c0392b;
            font-size: 12px; font-weight: 600;
            text-decoration: none;
            transition: all 0.2s;
        }
        .btn-logout:hover { background: rgba(231,76,60,0.12); border-color: #e74c3c; color: #e74c3c; }

        /* ===== PAGE CONTENT ===== */
        .page-content {
            padding: 28px;
            flex: 1;
        }

        .page-title-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
        }
        .page-title-row h1 {
            font-family: 'Playfair Display', serif;
            font-size: 26px;
            color: var(--white);
        }
        .page-title-row p {
            font-size: 13px;
            color: var(--text-muted);
            margin-top: 4px;
        }

        .btn-action {
            display: inline-flex; align-items: center; gap: 7px;
            padding: 9px 20px;
            background: var(--gold);
            color: var(--navy-mid);
            border: none; border-radius: 8px;
            font-weight: 700;
            font-size: 13px;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s;
        }
        .btn-action:hover {
            background: var(--gold-light);
            transform: translateY(-1px);
        }

        /* ===== STAT CARDS ===== */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            margin-bottom: 24px;
        }

        .stat-card {
            background: var(--navy-card);
            border: 1px solid var(--navy-border);
            border-radius: 12px;
            padding: 18px 20px;
            transition: all 0.2s;
        }
        .stat-card:hover { border-color: var(--gold); transform: translateY(-2px); }

        .stat-label {
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: var(--text-dim);
            font-weight: 700;
            margin-bottom: 8px;
        }
        .stat-value {
            font-family: 'Playfair Display', serif;
            font-size: 32px;
            color: var(--white);
            line-height: 1;
        }
        .stat-value.gold { color: var(--gold); }
        .stat-value.green { color: #4ade80; }
        .stat-sub {
            font-size: 12px;
            color: var(--text-muted);
            margin-top: 6px;
        }

        /* ===== FILTER TABS ===== */
        .filter-tabs {
            display: flex;
            gap: 12px;
            margin-bottom: 20px;
            border-bottom: 1px solid var(--navy-border);
            padding-bottom: 12px;
        }
        .filter-tab {
            padding: 8px 20px;
            background: transparent;
            border: none;
            color: var(--text-muted);
            font-weight: 600;
            font-size: 13px;
            cursor: pointer;
            border-radius: 20px;
            transition: all 0.2s;
        }
        .filter-tab.active {
            background: var(--gold);
            color: var(--navy-mid);
        }
        .filter-tab:hover:not(.active) {
            background: var(--gold-pale);
            color: var(--gold);
        }

        /* ===== DATA CARD ===== */
        .data-card {
            background: var(--navy-card);
            border: 1px solid var(--navy-border);
            border-radius: 12px;
            overflow: hidden;
            margin-bottom: 24px;
        }

        .data-card-header {
            padding: 16px 20px;
            border-bottom: 1px solid var(--navy-border);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .data-card-header h3 {
            font-size: 15px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .data-card-header h3 i { color: var(--gold); }

        table {
            width: 100%;
            border-collapse: collapse;
        }
        th {
            padding: 12px 16px;
            text-align: left;
            font-size: 11px;
            font-weight: 700;
            color: var(--text-dim);
            text-transform: uppercase;
            letter-spacing: 1px;
            border-bottom: 1px solid var(--navy-border);
        }
        td {
            padding: 12px 16px;
            font-size: 13px;
            color: var(--text-muted);
            border-bottom: 1px solid rgba(31,61,94,0.5);
        }
        tr:hover td { color: var(--text-primary); }

        .badge {
            display: inline-flex; align-items: center; gap: 4px;
            padding: 3px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }
        .badge-available {
            background: rgba(74,222,128,0.1);
            border: 1px solid rgba(74,222,128,0.25);
            color: #4ade80;
        }
        .badge-booked {
            background: rgba(248,113,113,0.1);
            border: 1px solid rgba(248,113,113,0.25);
            color: #f87171;
        }
        .badge-admin {
            background: rgba(201,168,76,0.15);
            border: 1px solid rgba(201,168,76,0.35);
            color: var(--gold);
        }
        .badge-user {
            background: rgba(74,144,226,0.12);
            border: 1px solid rgba(74,144,226,0.25);
            color: #7ab3e0;
        }
        .badge-confirmee {
            background: rgba(74,222,128,0.1);
            border: 1px solid rgba(74,222,128,0.25);
            color: #4ade80;
        }
        .badge-annulee {
            background: rgba(248,113,113,0.1);
            border: 1px solid rgba(248,113,113,0.25);
            color: #f87171;
        }
        .badge-terminee {
            background: rgba(251,191,36,0.1);
            border: 1px solid rgba(251,191,36,0.25);
            color: #fbbf24;
        }

        .action-btn {
            width: 30px; height: 30px;
            border-radius: 6px;
            background: transparent;
            border: 1px solid var(--navy-border);
            color: var(--text-dim);
            cursor: pointer;
            transition: all 0.2s;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin: 0 2px;
        }
        .action-btn:hover { border-color: var(--gold); color: var(--gold); }
        .action-btn.danger:hover { border-color: #e74c3c; color: #e74c3c; }

        /* ===== BILAN CARDS ===== */
        .bilan-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            margin-bottom: 24px;
        }

        .bilan-card {
            background: var(--navy-card);
            border: 1px solid var(--navy-border);
            border-radius: 12px;
            padding: 20px;
        }
        .bilan-card h4 {
            font-size: 14px;
            color: var(--gold);
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .bilan-item {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid rgba(31,61,94,0.5);
        }
        .bilan-item:last-child { border-bottom: none; }
        .bilan-label { color: var(--text-muted); font-size: 13px; }
        .bilan-value { font-weight: 700; font-size: 18px; color: var(--gold); }

        @media (max-width: 900px) {
            .sidebar { width: 70px; }
            .sidebar-logo .logo-text, .sidebar-user .user-info, .nav-section-label, .nav-item span:not(.nav-badge) { display: none; }
            .main-wrap { margin-left: 70px; }
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
            .bilan-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<%
    String nom = u.getNom();
    String initiales = nom.length() >= 2 ? 
        String.valueOf(nom.charAt(0)).toUpperCase() + String.valueOf(nom.charAt(nom.length()-1)).toUpperCase() :
        String.valueOf(nom.charAt(0)).toUpperCase();
%>

<!-- SIDEBAR -->
<aside class="sidebar">
    <a href="dashboard.jsp" class="sidebar-logo">
        <div class="logo-icon"><i class="fa fa-building-columns"></i></div>
        <div class="logo-text">
            <strong>Hôtel Royal</strong>
            <span>Dashboard</span>
        </div>
    </a>

    <nav class="sidebar-nav">
        <div class="nav-section-label">Navigation</div>
        <a href="dashboard.jsp" class="nav-item active">
            <i class="fa fa-gauge-high"></i> <span>Tableau de bord</span>
        </a>
        <a href="chambres.jsp" class="nav-item">
            <i class="fa fa-bed"></i> <span>Chambres</span>
        </a>
        <a href="ReservationServlet" class="nav-item">
            <i class="fa fa-calendar-check"></i> <span>Réservations</span>
            <span class="nav-badge"><%= reservationsActives.size() %></span>
        </a>
        
        <% if (isAdmin) { %>
        <div class="nav-section-label">Administration</div>
        <a href="GestionChambreServlet" class="nav-item">
            <i class="fa fa-door-open"></i> <span>Gérer chambres</span>
        </a>
        <a href="GestionUtilisateurServlet" class="nav-item">
            <i class="fa fa-users-cog"></i> <span>Gérer utilisateurs</span>
        </a>
        <% } %>
        
        <div class="nav-section-label">Compte</div>
        <a href="LogoutServlet" class="nav-item">
            <i class="fa fa-right-from-bracket"></i> <span>Déconnexion</span>
        </a>
    </nav>

    <div class="sidebar-user">
        <div class="user-avatar"><%= initiales %></div>
        <div class="user-info">
            <strong><%= nom %></strong>
            <span><%= u.getRole().toUpperCase() %></span>
        </div>
    </div>
</aside>

<!-- MAIN CONTENT -->
<div class="main-wrap">
    <header class="topbar">
        <div class="topbar-left">
            <span class="current">Tableau de bord</span>
        </div>
        <div class="topbar-right">
            <div class="topbar-time">
                <i class="fa fa-clock"></i>
                <span id="clock"></span>
            </div>
            <a href="LogoutServlet" class="btn-logout">
                <i class="fa fa-right-from-bracket"></i> Déconnexion
            </a>
        </div>
    </header>

    <main class="page-content">
        <div class="page-title-row">
            <div>
                <h1>Tableau de bord</h1>
                <p>Bienvenue, <strong style="color:var(--gold)"><%= nom %></strong> — Gérez votre hôtel en temps réel</p>
            </div>
            <% if (isAdmin) { %>
            <a href="GestionChambreServlet?action=ajouter" class="btn-action">
                <i class="fa fa-plus"></i> Ajouter une chambre
            </a>
            <% } %>
        </div>

        <!-- STAT CARDS -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-label">Chambres totales</div>
                <div class="stat-value gold"><%= toutesChambres.size() %></div>
                <div class="stat-sub"><i class="fa fa-bed"></i> au total</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Chambres disponibles</div>
                <div class="stat-value green"><%= chambresDisponibles.size() %></div>
                <div class="stat-sub"><i class="fa fa-check-circle"></i> prêtes à réserver</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Réservations actives</div>
                <div class="stat-value gold"><%= reservationsActives.size() %></div>
                <div class="stat-sub"><i class="fa fa-calendar-check"></i> en cours</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Utilisateurs</div>
                <div class="stat-value"><%= isAdmin && tousUtilisateurs != null ? tousUtilisateurs.size() : 1 %></div>
                <div class="stat-sub"><i class="fa fa-users"></i> inscrits</div>
            </div>
        </div>

        <!-- BILAN FINANCIER -->
        <div class="bilan-grid">
            <div class="bilan-card">
                <h4><i class="fa fa-calendar-week"></i> Bilan de la semaine</h4>
                <div class="bilan-item">
                    <span class="bilan-label">Montant total des réservations</span>
                    <span class="bilan-value"><%= String.format("%.2f", totalSemaine) %> $</span>
                </div>
                <div class="bilan-item">
                    <span class="bilan-label">Nombre de chambres réservées</span>
                    <span class="bilan-value"><%= nbReservationsSemaine %></span>
                </div>
            </div>
            <div class="bilan-card">
                <h4><i class="fa fa-calendar-month"></i> Bilan du mois</h4>
                <div class="bilan-item">
                    <span class="bilan-label">Montant total des réservations</span>
                    <span class="bilan-value"><%= String.format("%.2f", totalMois) %> $</span>
                </div>
                <div class="bilan-item">
                    <span class="bilan-label">Nombre de chambres réservées</span>
                    <span class="bilan-value"><%= nbReservationsMois %></span>
                </div>
            </div>
        </div>

        <!-- LISTE DES CHAMBRES AVEC FILTRES -->
        <div class="data-card">
            <div class="data-card-header">
                <h3><i class="fa fa-bed"></i> Liste des chambres</h3>
            </div>
            <div class="filter-tabs">
                <button class="filter-tab active" data-filter="all">Toutes les chambres (<%= toutesChambres.size() %>)</button>
                <button class="filter-tab" data-filter="available">Chambres disponibles (<%= chambresDisponibles.size() %>)</button>
                <button class="filter-tab" data-filter="unavailable">Chambres non disponibles (<%= chambresNonDisponibles.size() %>)</button>
            </div>
            <div id="chambres-table-container">
                <table>
                    <thead>
                        <tr>
                            <th>N° Chambre</th>
                            <th>Type</th>
                            <th>Prix / nuit</th>
                            <th>Statut</th>
                            <% if (isAdmin) { %>
                            <th>Actions</th>
                            <% } %>
                        </tr>
                    </thead>
                    <tbody id="chambres-table-body">
                        <% for (Chambre ch : toutesChambres) { 
                            boolean estDisponible = "disponible".equalsIgnoreCase(ch.getEtat());
                        %>
                        <tr data-status="<%= estDisponible ? "available" : "unavailable" %>">
                            <td><%= ch.getNumeroChambre() %></td>
                            <td><%= ch.getTypeChambre() %></td>
                            <td><%= String.format("%.2f", ch.getPrix()) %> $</td>
                            <td>
                                <span class="badge <%= estDisponible ? "badge-available" : "badge-booked" %>">
                                    <i class="fa <%= estDisponible ? "fa-circle-check" : "fa-circle-xmark" %>"></i>
                                    <%= estDisponible ? "Disponible" : "Occupée" %>
                                </span>
                            </td>
                            <% if (isAdmin) { %>
                            <td>
                                <a href="GestionChambreServlet?action=modifier&id=<%= ch.getIdChambre() %>" class="action-btn" title="Modifier">
                                    <i class="fa fa-pen"></i>
                                </a>
                                <a href="GestionChambreServlet?action=supprimer&id=<%= ch.getIdChambre() %>" class="action-btn danger" title="Supprimer" 
                                   onclick="return confirm('Supprimer cette chambre ?')">
                                    <i class="fa fa-trash"></i>
                                </a>
                            </td>
                            <% } %>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- RÉSERVATIONS -->
        <div class="data-card">
            <div class="data-card-header">
                <h3><i class="fa fa-calendar-check"></i> <%= isAdmin ? "Réservations récentes" : "Mes réservations" %></h3>
                <a href="ReservationServlet?action=nouvelle" class="btn-action" style="padding: 5px 12px; font-size: 12px;">
                    <i class="fa fa-plus"></i> Nouvelle réservation
                </a>
            </div>
            <table>
                <thead>
                    <tr>
                        <th>Chambre</th>
                        <th>Arrivée</th>
                        <th>Départ</th>
                        <th>Statut</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                    List<Reservation> reservations = isAdmin ? reservationsActives : reservationsUtilisateur;
                    if (reservations != null && !reservations.isEmpty()) {
                        for (Reservation r : reservations) { 
                            Chambre chambreReservee = chambreDAO.trouverParId(r.getIdChambre());
                            String numeroChambre = chambreReservee != null ? chambreReservee.getNumeroChambre() : "N/A";
                            String badgeClass = "";
                            if ("confirmee".equalsIgnoreCase(r.getEtat())) {
                                badgeClass = "badge-confirmee";
                            } else if ("annulee".equalsIgnoreCase(r.getEtat())) {
                                badgeClass = "badge-annulee";
                            } else if ("terminee".equalsIgnoreCase(r.getEtat())) {
                                badgeClass = "badge-terminee";
                            } else {
                                badgeClass = "badge-available";
                            }
                    %>
                    <tr>
                        <td>Chambre <%= numeroChambre %></td>
                        <td><%= r.getDateDebut().format(formatter) %></td>
                        <td><%= r.getDateFin().format(formatter) %></td>
                        <td>
                            <span class="badge <%= badgeClass %>">
                                <i class="fa <%= "confirmee".equalsIgnoreCase(r.getEtat()) ? "fa-circle-check" : "fa-circle-info" %>"></i>
                                <%= r.getEtat() %>
                            </span>
                        </td>
                        <td>
                            <% if (!"annulee".equalsIgnoreCase(r.getEtat()) && !"terminee".equalsIgnoreCase(r.getEtat())) { %>
                            <a href="ReservationServlet?action=annuler&id=<%= r.getIdReservation() %>" 
                               class="action-btn danger" 
                               onclick="return confirm('Annuler cette réservation ?')"
                               title="Annuler">
                                <i class="fa fa-ban"></i>
                            </a>
                            <% } %>
                        </td>
                    </tr>
                    <% 
                        }
                    } else { 
                    %>
                    <tr>
                        <td colspan="5" style="text-align: center; padding: 30px;">
                            <i class="fa fa-calendar-alt" style="font-size: 24px; color: var(--text-dim);"></i>
                            <p style="margin-top: 10px;">Aucune réservation trouvée</p>
                            <a href="ReservationServlet?action=nouvelle" class="btn-action" style="margin-top: 10px; display: inline-block;">
                                <i class="fa fa-plus"></i> Faire une réservation
                            </a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <!-- GESTION DES UTILISATEURS (ADMIN ONLY) -->
        <% if (isAdmin && tousUtilisateurs != null && !tousUtilisateurs.isEmpty()) { %>
        <div class="data-card">
            <div class="data-card-header">
                <h3><i class="fa fa-users"></i> Gestion des utilisateurs</h3>
                <a href="GestionUtilisateurServlet?action=ajouter" class="btn-action" style="padding: 5px 12px; font-size: 12px;">
                    <i class="fa fa-user-plus"></i> Nouvel utilisateur
                </a>
            </div>
            <table>
                <thead>
                    <tr>
                        <th>Nom</th>
                        <th>Email</th>
                        <th>Rôle</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Utilisateur user : tousUtilisateurs) { %>
                    <tr>
                        <td><%= user.getNom() %></td>
                        <td><%= user.getEmail() %></td>
                        <td>
                            <span class="badge <%= "admin".equalsIgnoreCase(user.getRole()) ? "badge-admin" : "badge-user" %>">
                                <i class="fa <%= "admin".equalsIgnoreCase(user.getRole()) ? "fa-crown" : "fa-user" %>"></i>
                                <%= user.getRole() %>
                            </span>
                        </td>
                        <td>
                            <a href="GestionUtilisateurServlet?action=modifier&id=<%= user.getId() %>" class="action-btn" title="Modifier">
                                <i class="fa fa-pen"></i>
                            </a>
                            <% if (user.getId() != u.getId()) { %>
                            <a href="GestionUtilisateurServlet?action=supprimer&id=<%= user.getId() %>" class="action-btn danger" 
                               onclick="return confirm('Supprimer cet utilisateur ?')" title="Supprimer">
                                <i class="fa fa-trash"></i>
                            </a>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% } %>

    </main>
</div>

<script>
    // Horloge
    function updateClock() {
        const now = new Date();
        const h = String(now.getHours()).padStart(2,'0');
        const m = String(now.getMinutes()).padStart(2,'0');
        const clockElement = document.getElementById('clock');
        if (clockElement) {
            clockElement.textContent = h + ':' + m;
        }
    }
    updateClock();
    setInterval(updateClock, 1000);

    // Filtrage des chambres
    const filterTabs = document.querySelectorAll('.filter-tab');
    const tableRows = document.querySelectorAll('#chambres-table-body tr');
    
    if (filterTabs.length > 0 && tableRows.length > 0) {
        filterTabs.forEach(tab => {
            tab.addEventListener('click', () => {
                filterTabs.forEach(t => t.classList.remove('active'));
                tab.classList.add('active');
                const filter = tab.dataset.filter;
                
                tableRows.forEach(row => {
                    if (filter === 'all') {
                        row.style.display = '';
                    } else {
                        const status = row.dataset.status;
                        row.style.display = status === filter ? '' : 'none';
                    }
                });
            });
        });
    }
</script>

</body>
</html>