<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.gestionhotel.modele.Utilisateur" %>
<%@ page import="com.gestionhotel.dao.UtilisateurDAO" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Administration — Hôtel Royal</title>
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
            --success:    #2ecc71;
            --danger:     #e74c3c;
            --sidebar-w:  240px;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Raleway', sans-serif;
            background: var(--gray-soft);
            display: flex;
            min-height: 100vh;
        }

        /* ===== SIDEBAR ===== */
        .sidebar {
            width: var(--sidebar-w);
            background: var(--navy);
            display: flex;
            flex-direction: column;
            position: fixed;
            top: 0; left: 0; bottom: 0;
            z-index: 200;
            border-right: 1px solid rgba(201,168,76,0.15);
        }

        .sidebar-logo {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 22px 20px;
            border-bottom: 1px solid rgba(201,168,76,0.15);
            text-decoration: none;
        }

        .sidebar-logo i { color: var(--gold); font-size: 20px; }

        .sidebar-logo span {
            font-family: 'Playfair Display', serif;
            font-size: 17px;
            color: white;
        }

        .sidebar-logo span em { color: var(--gold); font-style: normal; }

        .sidebar-section {
            padding: 16px 14px 6px;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: rgba(255,255,255,0.25);
        }

        .sidebar-nav {
            flex: 1;
            overflow-y: auto;
            padding: 6px 10px;
        }

        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 11px;
            padding: 11px 14px;
            border-radius: 6px;
            color: rgba(255,255,255,0.65);
            text-decoration: none;
            font-size: 13.5px;
            font-weight: 600;
            transition: all 0.2s;
            margin-bottom: 2px;
        }

        .sidebar-nav a i {
            font-size: 14px;
            color: rgba(255,255,255,0.35);
            width: 18px;
            text-align: center;
        }

        .sidebar-nav a:hover {
            background: rgba(201,168,76,0.1);
            color: var(--gold-light);
        }

        .sidebar-nav a:hover i { color: var(--gold); }

        .sidebar-nav a.active {
            background: rgba(201,168,76,0.15);
            color: var(--gold-light);
            border-left: 3px solid var(--gold);
        }

        .sidebar-nav a.active i { color: var(--gold); }

        .sidebar-divider {
            height: 1px;
            background: rgba(255,255,255,0.07);
            margin: 8px 14px;
        }

        .sidebar-footer {
            padding: 16px 14px;
            border-top: 1px solid rgba(201,168,76,0.12);
        }

        .sidebar-user {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 10px;
        }

        .sidebar-avatar {
            width: 36px; height: 36px;
            background: rgba(201,168,76,0.2);
            border: 1.5px solid var(--gold);
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }

        .sidebar-avatar i { color: var(--gold); font-size: 14px; }

        .sidebar-user-info strong {
            display: block;
            font-size: 13px;
            color: white;
            line-height: 1.3;
        }

        .sidebar-user-info span {
            font-size: 11px;
            color: rgba(255,255,255,0.35);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .btn-logout {
            display: flex;
            align-items: center;
            gap: 8px;
            width: 100%;
            padding: 9px 14px;
            background: rgba(231,76,60,0.1);
            border: 1px solid rgba(231,76,60,0.25);
            border-radius: 6px;
            color: #e74c3c;
            text-decoration: none;
            font-size: 12.5px;
            font-weight: 700;
            transition: all 0.2s;
        }

        .btn-logout:hover { background: rgba(231,76,60,0.2); }

        /* ===== MAIN ===== */
        .main {
            margin-left: var(--sidebar-w);
            flex: 1;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* ===== TOPBAR ===== */
        .topbar {
            background: var(--white);
            border-bottom: 1px solid rgba(201,168,76,0.15);
            padding: 0 32px;
            height: 62px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .topbar-left h1 {
            font-family: 'Playfair Display', serif;
            font-size: 20px;
            color: var(--navy);
        }

        .topbar-left p {
            font-size: 12px;
            color: var(--text-muted);
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .topbar-badge {
            position: relative;
            cursor: pointer;
            color: var(--text-muted);
            font-size: 16px;
            transition: color 0.2s;
        }

        .topbar-badge:hover { color: var(--navy); }

        .badge-dot {
            position: absolute;
            top: -3px; right: -3px;
            width: 8px; height: 8px;
            background: var(--danger);
            border-radius: 50%;
            border: 1.5px solid white;
        }

        .topbar-date {
            font-size: 12.5px;
            color: var(--text-muted);
            background: var(--gray-soft);
            padding: 6px 14px;
            border-radius: 20px;
            border: 1px solid rgba(0,0,0,0.06);
        }

        /* ===== PAGE CONTENT ===== */
        .page-content {
            padding: 28px 32px;
            flex: 1;
        }

        /* ===== STAT CARDS ===== */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            margin-bottom: 28px;
        }

        .stat-card {
            background: var(--white);
            border-radius: 10px;
            padding: 20px 22px;
            border: 1px solid rgba(201,168,76,0.1);
            display: flex;
            align-items: center;
            gap: 16px;
            transition: all 0.25s;
        }

        .stat-card:hover {
            box-shadow: 0 6px 20px rgba(201,168,76,0.12);
            border-color: rgba(201,168,76,0.3);
            transform: translateY(-2px);
        }

        .stat-icon {
            width: 50px; height: 50px;
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
            font-size: 20px;
        }

        .stat-icon.gold   { background: var(--gold-pale);              color: var(--gold); }
        .stat-icon.navy   { background: rgba(13,27,42,0.08);           color: var(--navy); }
        .stat-icon.green  { background: rgba(46,204,113,0.1);          color: var(--success); }
        .stat-icon.red    { background: rgba(231,76,60,0.1);           color: var(--danger); }

        .stat-info strong {
            display: block;
            font-family: 'Playfair Display', serif;
            font-size: 26px;
            color: var(--navy);
            line-height: 1.1;
        }

        .stat-info span {
            font-size: 12px;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* ===== SECTION TITRE ===== */
        .section-head {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
        }

        .section-head h2 {
            font-family: 'Playfair Display', serif;
            font-size: 20px;
            color: var(--navy);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-head h2 i { color: var(--gold); font-size: 17px; }

        .btn-add {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 9px 20px;
            background: var(--gold);
            color: var(--navy);
            border: none;
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 12.5px;
            font-weight: 700;
            letter-spacing: 0.5px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.25s;
        }

        .btn-add:hover {
            background: var(--gold-light);
            transform: translateY(-1px);
        }

        /* ===== TABLES ===== */
        .table-card {
            background: var(--white);
            border-radius: 10px;
            overflow: hidden;
            border: 1px solid rgba(201,168,76,0.1);
            margin-bottom: 28px;
        }

        .table-toolbar {
            padding: 14px 20px;
            border-bottom: 1px solid rgba(0,0,0,0.05);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
        }

        .search-wrap {
            position: relative;
            flex: 1;
            max-width: 280px;
        }

        .search-wrap i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            font-size: 13px;
        }

        .search-wrap input {
            width: 100%;
            padding: 8px 12px 8px 34px;
            border: 1px solid rgba(0,0,0,0.1);
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 13px;
            outline: none;
            transition: border-color 0.2s;
        }

        .search-wrap input:focus { border-color: var(--gold); }

        table { width: 100%; border-collapse: collapse; }

        thead tr { background: var(--navy); }

        thead th {
            padding: 12px 18px;
            text-align: left;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            color: rgba(255,255,255,0.55);
        }

        thead th:first-child { color: var(--gold); }

        tbody tr {
            border-bottom: 1px solid rgba(0,0,0,0.04);
            transition: background 0.15s;
        }

        tbody tr:last-child { border-bottom: none; }
        tbody tr:hover { background: rgba(201,168,76,0.04); }

        tbody td {
            padding: 13px 18px;
            font-size: 13.5px;
            color: var(--text-dark);
        }

        .id-badge {
            width: 28px; height: 28px;
            background: rgba(13,27,42,0.07);
            border-radius: 50%;
            display: inline-flex;
            align-items: center; justify-content: center;
            font-size: 11.5px;
            font-weight: 700;
            color: var(--navy-mid);
        }

        .role-pill {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        .role-admin {
            background: var(--gold-pale);
            color: #8b6914;
            border: 1px solid rgba(201,168,76,0.3);
        }

        .role-client {
            background: rgba(13,27,42,0.06);
            color: var(--navy-mid);
            border: 1px solid rgba(13,27,42,0.1);
        }

        .dispo-pill {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: 700;
        }

        .dispo-oui {
            background: rgba(46,204,113,0.1);
            color: #1a7a3c;
            border: 1px solid rgba(46,204,113,0.25);
        }

        .dispo-non {
            background: rgba(231,76,60,0.08);
            color: #a93226;
            border: 1px solid rgba(231,76,60,0.2);
        }

        /* Actions */
        .actions { display: flex; gap: 6px; align-items: center; }

        .btn-action {
            width: 30px; height: 30px;
            border-radius: 6px;
            display: inline-flex;
            align-items: center; justify-content: center;
            text-decoration: none;
            font-size: 12px;
            transition: all 0.2s;
            border: 1px solid transparent;
            cursor: pointer;
            background: transparent;
        }

        .btn-edit {
            color: var(--navy-mid);
            border-color: rgba(13,27,42,0.15);
        }

        .btn-edit:hover {
            background: rgba(13,27,42,0.07);
            border-color: var(--navy-mid);
        }

        .btn-del {
            color: var(--danger);
            border-color: rgba(231,76,60,0.2);
        }

        .btn-del:hover {
            background: rgba(231,76,60,0.08);
            border-color: var(--danger);
        }

        /* Formulaire modal */
        .form-panel {
            background: var(--white);
            border-radius: 10px;
            border: 1px solid rgba(201,168,76,0.15);
            padding: 24px 28px;
            margin-bottom: 28px;
            display: none;
        }

        .form-panel.open { display: block; }

        .form-panel h3 {
            font-family: 'Playfair Display', serif;
            font-size: 18px;
            color: var(--navy);
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 9px;
        }

        .form-panel h3 i { color: var(--gold); }

        .form-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-bottom: 16px;
        }

        .form-group { display: flex; flex-direction: column; }

        .form-group label {
            font-size: 11px;
            font-weight: 700;
            color: var(--text-muted);
            letter-spacing: 1px;
            text-transform: uppercase;
            margin-bottom: 7px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            padding: 10px 13px;
            border: 1.5px solid rgba(0,0,0,0.1);
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 13.5px;
            color: var(--text-dark);
            outline: none;
            transition: border-color 0.2s;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus { border-color: var(--gold); }

        .form-actions { display: flex; gap: 10px; }

        .btn-save {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 10px 22px;
            background: var(--gold);
            color: var(--navy);
            border: none;
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-save:hover { background: var(--gold-light); }

        .btn-cancel-form {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 10px 22px;
            background: transparent;
            color: var(--text-muted);
            border: 1.5px solid rgba(0,0,0,0.1);
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-cancel-form:hover { border-color: var(--danger); color: var(--danger); }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 50px 20px;
            color: var(--text-muted);
        }

        .empty-state i { font-size: 36px; color: rgba(201,168,76,0.3); margin-bottom: 12px; }

        /* Alerte succès */
        .alert-success {
            display: flex;
            align-items: center;
            gap: 10px;
            background: rgba(46,204,113,0.1);
            border: 1px solid rgba(46,204,113,0.3);
            border-radius: 6px;
            padding: 12px 16px;
            margin-bottom: 20px;
            color: #1a7a3c;
            font-size: 13.5px;
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 1100px) {
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 768px) {
            .sidebar { transform: translateX(-100%); }
            .main { margin-left: 0; }
            .page-content { padding: 20px 16px; }
            .stats-grid { grid-template-columns: 1fr 1fr; }
            .form-row { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<%
    Utilisateur u = (Utilisateur) session.getAttribute("utilisateurConnecte");
    if (u == null || !"admin".equalsIgnoreCase(u.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Charger stats depuis la BDD
    UtilisateurDAO utilisateurDAO = new UtilisateurDAO();
    List<Utilisateur> utilisateurs = utilisateurDAO.listerTous();
    int totalClients = utilisateurDAO.compterClients();

    String msgSucces = (String) request.getAttribute("succes");
%>

<!-- ===== SIDEBAR ===== -->
<aside class="sidebar">

    <a href="index.jsp" class="sidebar-logo">
        <i class="fa fa-building-columns"></i>
        <span>Hôtel <em>Royal</em></span>
    </a>

    <div class="sidebar-nav">
        <div class="sidebar-section">Navigation</div>

        <a href="gestionAdmin.jsp" class="active">
            <i class="fa fa-gauge-high"></i> Dashboard
        </a>
        <a href="GestionChambreServlet">
            <i class="fa fa-bed"></i> Chambres
        </a>
        <a href="ReservationServlet">
            <i class="fa fa-calendar-check"></i> Réservations
        </a>

        <div class="sidebar-divider"></div>
        <div class="sidebar-section">Gestion</div>

        <a href="gestionAdmin.jsp?section=utilisateurs">
            <i class="fa fa-users"></i> Utilisateurs
        </a>
        <a href="contact.jsp">
            <i class="fa fa-envelope"></i> Messages
        </a>

        <div class="sidebar-divider"></div>

        <a href="index.jsp">
            <i class="fa fa-house"></i> Voir le site
        </a>
    </div>

    <div class="sidebar-footer">
        <div class="sidebar-user">
            <div class="sidebar-avatar"><i class="fa fa-user-tie"></i></div>
            <div class="sidebar-user-info">
                <strong><%= u.getNom() %></strong>
                <span>Administrateur</span>
            </div>
        </div>
        <a href="LogoutServlet" class="btn-logout">
            <i class="fa fa-right-from-bracket"></i> Déconnexion
        </a>
    </div>

</aside>

<!-- ===== MAIN ===== -->
<div class="main">

    <!-- TOPBAR -->
    <div class="topbar">
        <div class="topbar-left">
            <h1>Tableau de bord</h1>
            <p>Bienvenue, <%= u.getNom() %> — gestion de l'hôtel</p>
        </div>
        <div class="topbar-right">
            <div class="topbar-badge">
                <i class="fa fa-bell"></i>
                <span class="badge-dot"></span>
            </div>
            <span class="topbar-date">
                <i class="fa fa-calendar" style="margin-right:6px;color:var(--gold);"></i>
                <script>document.write(new Date().toLocaleDateString('fr-FR', {weekday:'long', year:'numeric', month:'long', day:'numeric'}));</script>
            </span>
        </div>
    </div>

    <!-- PAGE CONTENT -->
    <div class="page-content">

        <% if (msgSucces != null) { %>
        <div class="alert-success">
            <i class="fa fa-circle-check"></i>
            <%= msgSucces %>
        </div>
        <% } %>

        <!-- ===== STAT CARDS ===== -->
        <div class="stats-grid">

            <div class="stat-card">
                <div class="stat-icon navy"><i class="fa fa-users"></i></div>
                <div class="stat-info">
                    <strong><%= totalClients %></strong>
                    <span>Clients inscrits</span>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon gold"><i class="fa fa-bed"></i></div>
                <div class="stat-info">
                    <strong>9</strong>
                    <span>Chambres au total</span>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon green"><i class="fa fa-calendar-check"></i></div>
                <div class="stat-info">
                    <strong>4</strong>
                    <span>Réservations actives</span>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon red"><i class="fa fa-envelope"></i></div>
                <div class="stat-info">
                    <strong>2</strong>
                    <span>Messages non lus</span>
                </div>
            </div>

        </div>

        <!-- ===== GESTION UTILISATEURS ===== -->
        <div class="section-head">
            <h2><i class="fa fa-users"></i> Gestion des utilisateurs</h2>
            <button class="btn-add" onclick="toggleForm('formAjoutUser')">
                <i class="fa fa-user-plus"></i> Ajouter un utilisateur
            </button>
        </div>

        <!-- Formulaire ajout utilisateur -->
        <div class="form-panel" id="formAjoutUser">
            <h3><i class="fa fa-user-plus"></i> Nouvel utilisateur</h3>
            <form action="AdminServlet" method="post">
                <input type="hidden" name="action" value="ajouterUtilisateur">
                <div class="form-row">
                    <div class="form-group">
                        <label>Nom complet</label>
                        <input type="text" name="nom" placeholder="Jean Dupont" required>
                    </div>
                    <div class="form-group">
                        <label>Adresse e-mail</label>
                        <input type="email" name="email" placeholder="jean@email.com" required>
                    </div>
                    <div class="form-group">
                        <label>Mot de passe</label>
                        <input type="password" name="motDePasse" placeholder="••••••••" required>
                    </div>
                </div>
                <div class="form-row" style="grid-template-columns: 1fr 2fr;">
                    <div class="form-group">
                        <label>Rôle</label>
                        <select name="role">
                            <option value="client">Client</option>
                            <option value="admin">Administrateur</option>
                        </select>
                    </div>
                </div>
                <div class="form-actions">
                    <button type="submit" class="btn-save">
                        <i class="fa fa-check"></i> Enregistrer
                    </button>
                    <button type="button" class="btn-cancel-form" onclick="toggleForm('formAjoutUser')">
                        <i class="fa fa-xmark"></i> Annuler
                    </button>
                </div>
            </form>
        </div>

        <!-- Tableau utilisateurs -->
        <div class="table-card">
            <div class="table-toolbar">
                <div class="search-wrap">
                    <i class="fa fa-magnifying-glass"></i>
                    <input type="text" id="searchUser" placeholder="Rechercher un utilisateur..." oninput="filtrerTableau('tableUsers', this.value)">
                </div>
                <span style="font-size:12px; color:var(--text-muted);"><%= utilisateurs.size() %> utilisateur(s)</span>
            </div>
            <table id="tableUsers">
                <thead>
                    <tr>
                        <th>#</th>
                        <th><i class="fa fa-user" style="color:var(--gold);margin-right:5px;"></i> Nom</th>
                        <th><i class="fa fa-envelope" style="color:var(--gold);margin-right:5px;"></i> Email</th>
                        <th>Rôle</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <% if (utilisateurs.isEmpty()) { %>
                    <tr>
                        <td colspan="5">
                            <div class="empty-state">
                                <i class="fa fa-users-slash"></i>
                                <p>Aucun utilisateur trouvé.</p>
                            </div>
                        </td>
                    </tr>
                <% } else {
                    for (Utilisateur utilisateur : utilisateurs) { %>
                    <tr>
                        <td><span class="id-badge"><%= utilisateur.getId() %></span></td>
                        <td>
                            <strong style="font-size:14px;"><%= utilisateur.getNom() %></strong>
                        </td>
                        <td style="color:var(--text-muted);"><%= utilisateur.getEmail() %></td>
                        <td>
                            <% if ("admin".equalsIgnoreCase(utilisateur.getRole())) { %>
                                <span class="role-pill role-admin">
                                    <i class="fa fa-shield-halved"></i> Admin
                                </span>
                            <% } else { %>
                                <span class="role-pill role-client">
                                    <i class="fa fa-user"></i> Client
                                </span>
                            <% } %>
                        </td>
                        <td>
                            <div class="actions">
                                <a href="AdminServlet?action=supprimerUtilisateur&id=<%= utilisateur.getId() %>"
                                   class="btn-action btn-del"
                                   onclick="return confirm('Supprimer cet utilisateur ?')"
                                   title="Supprimer">
                                    <i class="fa fa-trash"></i>
                                </a>
                            </div>
                        </td>
                    </tr>
                <%  }
                   } %>
                </tbody>
            </table>
        </div>

        <!-- ===== SECTION RAPIDE : CHAMBRES ===== -->
        <div class="section-head">
            <h2><i class="fa fa-bed"></i> Accès rapide — Chambres</h2>
            <a href="GestionChambreServlet" class="btn-add">
                <i class="fa fa-arrow-right"></i> Gérer les chambres
            </a>
        </div>

        <div class="table-card" style="padding:24px 28px;">
            <p style="color:var(--text-muted); font-size:14px; line-height:1.7;">
                <i class="fa fa-circle-info" style="color:var(--gold); margin-right:8px;"></i>
                La gestion complète des chambres (ajout, modification, suppression, disponibilité) est disponible dans la section
                <strong style="color:var(--navy);">Chambres</strong> via le menu latéral ou le bouton ci-dessus.
            </p>
        </div>

    </div><!-- /page-content -->
</div><!-- /main -->

<script>
    /* Toggle formulaire */
    function toggleForm(id) {
        const f = document.getElementById(id);
        f.classList.toggle('open');
    }

    /* Filtre tableau en temps réel */
    function filtrerTableau(tableId, query) {
        const rows = document.querySelectorAll('#' + tableId + ' tbody tr');
        const q = query.toLowerCase();
        rows.forEach(row => {
            row.style.display = row.textContent.toLowerCase().includes(q) ? '' : 'none';
        });
    }
</script>

</body>
</html>
