<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionhotel.modele.Utilisateur" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des utilisateurs — Hôtel JACKSON</title>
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

        /* ===== NAVBAR (identique à index.jsp) ===== */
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
        .nav-links a.admin-link { color: var(--gold); }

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
        .btn-nav-danger {
            border: 1.5px solid rgba(255,255,255,0.3);
            color: rgba(255,255,255,0.75); background: transparent;
        }
        .btn-nav-danger:hover { background: rgba(255,255,255,0.1); color: white; }

        /* ===== PAGE HEADER ===== */
        .page-header {
            background: linear-gradient(135deg, var(--navy) 0%, var(--navy-light) 100%);
            padding: 48px 40px 36px;
            border-bottom: 2px solid var(--gold);
            position: relative;
            overflow: hidden;
        }
        .page-header::before {
            content: '\f0c0';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            position: absolute; right: 60px; top: 50%;
            transform: translateY(-50%);
            font-size: 120px;
            color: rgba(201,168,76,0.06);
            pointer-events: none;
        }
        .page-header-inner { max-width: 1100px; margin: auto; }
        .page-breadcrumb {
            display: flex; align-items: center; gap: 8px;
            font-size: 12px; color: rgba(255,255,255,0.45);
            text-transform: uppercase; letter-spacing: 1px;
            margin-bottom: 10px;
        }
        .page-breadcrumb i { color: var(--gold); font-size: 11px; }
        .page-breadcrumb a { color: rgba(255,255,255,0.45); text-decoration: none; transition: color 0.2s; }
        .page-breadcrumb a:hover { color: var(--gold); }
        .page-header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 36px; color: white;
            display: flex; align-items: center; gap: 14px;
            margin-bottom: 6px;
        }
        .page-header h1 i { color: var(--gold); font-size: 28px; }
        .page-header p { color: rgba(255,255,255,0.55); font-size: 14.5px; }

        /* ===== LAYOUT ===== */
        .page-body {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 40px 60px;
            display: grid;
            grid-template-columns: 340px 1fr;
            gap: 30px;
            align-items: start;
        }

        /* ===== FORM CARD ===== */
        .form-card {
            background: white;
            border-radius: 10px;
            border: 1px solid rgba(201,168,76,0.2);
            box-shadow: 0 8px 30px rgba(0,0,0,0.07);
            overflow: hidden;
            position: sticky;
            top: 90px;
        }
        .form-card-header {
            background: linear-gradient(90deg, var(--navy), var(--navy-mid));
            padding: 18px 24px;
            display: flex; align-items: center; gap: 10px;
            border-bottom: 2px solid var(--gold);
        }
        .form-card-header i { color: var(--gold); font-size: 16px; }
        .form-card-header h3 {
            font-family: 'Playfair Display', serif;
            font-size: 17px; color: white;
        }
        .form-card-body { padding: 24px; }

        .form-group { margin-bottom: 18px; }
        .form-label {
            display: flex; align-items: center; gap: 7px;
            font-size: 11px; font-weight: 700;
            color: var(--text-muted);
            text-transform: uppercase; letter-spacing: 0.8px;
            margin-bottom: 7px;
        }
        .form-label i { color: var(--gold); font-size: 11px; }

        .form-input, .form-select {
            width: 100%;
            padding: 10px 14px;
            border: 1.5px solid #e5e7eb;
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 14px;
            color: var(--text-dark);
            background: var(--gray-soft);
            transition: border-color 0.2s, box-shadow 0.2s;
            outline: none;
        }
        .form-input:focus, .form-select:focus {
            border-color: var(--gold);
            background: white;
            box-shadow: 0 0 0 3px rgba(201,168,76,0.12);
        }
        .form-select { appearance: none; cursor: pointer; }

        .role-selector { display: flex; gap: 8px; }
        .role-option {
            flex: 1; display: flex; align-items: center; gap: 8px;
            justify-content: center;
            padding: 10px 8px;
            border: 1.5px solid #e5e7eb;
            border-radius: 6px;
            cursor: pointer;
            font-size: 13px; font-weight: 600;
            color: var(--text-muted);
            background: var(--gray-soft);
            transition: all 0.2s;
        }
        .role-option.selected, .role-option:hover {
            border-color: var(--gold);
            background: var(--gold-pale);
            color: var(--navy);
        }
        .role-option i { color: var(--gold); }

        .btn-submit {
            width: 100%;
            padding: 12px;
            background: var(--gold);
            color: var(--navy);
            border: none; border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 13px; font-weight: 700;
            letter-spacing: 1px; text-transform: uppercase;
            cursor: pointer;
            display: flex; align-items: center; justify-content: center; gap: 8px;
            transition: all 0.25s;
            margin-top: 8px;
        }
        .btn-submit:hover {
            background: var(--gold-light);
            transform: translateY(-1px);
            box-shadow: 0 6px 18px rgba(201,168,76,0.3);
        }
        .btn-cancel {
            width: 100%;
            padding: 10px;
            background: transparent;
            color: var(--text-muted);
            border: 1.5px solid #e5e7eb;
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 13px; font-weight: 600;
            cursor: pointer;
            display: flex; align-items: center; justify-content: center; gap: 7px;
            transition: all 0.2s;
            margin-top: 8px;
        }
        .btn-cancel:hover { border-color: var(--gold); color: var(--navy); }

        /* ===== RIGHT COLUMN ===== */
        .right-col { display: flex; flex-direction: column; gap: 20px; }

        /* Stats row */
        .stats-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
        }
        .stat-card {
            background: white;
            border-radius: 10px;
            border: 1px solid rgba(201,168,76,0.15);
            padding: 18px 20px;
            display: flex; align-items: center; gap: 14px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.05);
            transition: transform 0.2s;
        }
        .stat-card:hover { transform: translateY(-2px); }
        .stat-icon {
            width: 46px; height: 46px;
            background: var(--gold-pale);
            border: 1.5px solid rgba(201,168,76,0.3);
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }
        .stat-icon i { color: var(--gold); font-size: 18px; }
        .stat-info strong {
            display: block;
            font-family: 'Playfair Display', serif;
            font-size: 24px; color: var(--navy);
        }
        .stat-info span {
            font-size: 12px; color: var(--text-muted);
            text-transform: uppercase; letter-spacing: 0.8px;
        }

        /* ===== TABLE CARD ===== */
        .table-card {
            background: white;
            border-radius: 10px;
            border: 1px solid rgba(201,168,76,0.15);
            box-shadow: 0 8px 30px rgba(0,0,0,0.07);
            overflow: hidden;
        }
        .table-card-header {
            background: linear-gradient(90deg, var(--navy), var(--navy-mid));
            padding: 16px 24px;
            display: flex; align-items: center; justify-content: space-between;
            border-bottom: 2px solid var(--gold);
        }
        .table-card-header-left {
            display: flex; align-items: center; gap: 10px;
        }
        .table-card-header i { color: var(--gold); font-size: 15px; }
        .table-card-header h3 {
            font-family: 'Playfair Display', serif;
            font-size: 17px; color: white;
        }
        .table-count {
            background: rgba(201,168,76,0.2);
            color: var(--gold);
            font-size: 11px; font-weight: 700;
            padding: 3px 10px; border-radius: 20px;
            letter-spacing: 0.5px;
        }

        table { width: 100%; border-collapse: collapse; }
        thead tr {
            background: var(--gray-soft);
            border-bottom: 2px solid rgba(201,168,76,0.2);
        }
        th {
            padding: 12px 18px;
            text-align: left;
            font-size: 11px; font-weight: 700;
            color: var(--text-muted);
            text-transform: uppercase; letter-spacing: 1px;
        }
        td {
            padding: 14px 18px;
            font-size: 14px;
            color: var(--text-dark);
            border-bottom: 1px solid #f0ece3;
            vertical-align: middle;
        }
        tbody tr:last-child td { border-bottom: none; }
        tbody tr:hover { background: #fdf9f0; }
        tbody tr:hover td { color: var(--navy); }

        .id-pill {
            background: var(--gold-pale);
            color: var(--navy);
            border: 1px solid rgba(201,168,76,0.3);
            padding: 3px 10px; border-radius: 4px;
            font-size: 12px; font-weight: 700;
            font-family: monospace;
        }

        .user-info-cell {
            display: flex; align-items: center; gap: 10px;
        }
        .avatar {
            width: 36px; height: 36px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--gold), var(--navy-light));
            display: flex; align-items: center; justify-content: center;
            font-weight: 700; font-size: 13px;
            color: white; flex-shrink: 0;
            border: 2px solid rgba(201,168,76,0.4);
        }
        .user-info-cell span { font-weight: 600; }

        .email-cell {
            display: flex; align-items: center; gap: 7px;
            color: var(--text-muted); font-size: 13.5px;
        }
        .email-cell i { color: var(--gold); font-size: 11px; }

        .badge-admin {
            display: inline-flex; align-items: center; gap: 5px;
            background: rgba(201,168,76,0.12);
            color: #7a5c00;
            border: 1px solid rgba(201,168,76,0.4);
            padding: 4px 12px; border-radius: 20px;
            font-size: 11px; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.5px;
        }
        .badge-admin i { color: var(--gold); }

        .badge-user {
            display: inline-flex; align-items: center; gap: 5px;
            background: rgba(13,27,42,0.07);
            color: var(--navy-light);
            border: 1px solid rgba(13,27,42,0.15);
            padding: 4px 12px; border-radius: 20px;
            font-size: 11px; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.5px;
        }
        .badge-user i { color: var(--navy); }

        .actions-cell { display: flex; align-items: center; gap: 8px; }
        .btn-edit-row {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 6px 14px; border-radius: 5px;
            border: 1.5px solid rgba(201,168,76,0.4);
            background: var(--gold-pale); color: #7a5c00;
            font-size: 12px; font-weight: 700;
            text-decoration: none; transition: all 0.2s;
        }
        .btn-edit-row:hover {
            background: var(--gold); color: var(--navy);
            border-color: var(--gold);
        }
        .btn-del-row {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 6px 14px; border-radius: 5px;
            border: 1.5px solid rgba(220,53,69,0.3);
            background: rgba(220,53,69,0.06); color: #c0392b;
            font-size: 12px; font-weight: 700;
            text-decoration: none; transition: all 0.2s;
        }
        .btn-del-row:hover {
            background: #e74c3c; color: white;
            border-color: #e74c3c;
        }

        /* Empty state */
        .empty-state {
            text-align: center; padding: 50px 20px;
        }
        .empty-state i { font-size: 40px; color: rgba(201,168,76,0.3); margin-bottom: 12px; display: block; }
        .empty-state p { color: var(--text-muted); font-size: 14px; }

        /* Back button */
        .btn-back {
            display: inline-flex; align-items: center; gap: 8px;
            padding: 11px 22px;
            background: var(--navy); color: white;
            text-decoration: none; border-radius: 6px;
            font-size: 13px; font-weight: 600;
            letter-spacing: 0.5px; text-transform: uppercase;
            transition: all 0.25s;
            border: 1.5px solid transparent;
        }
        .btn-back:hover {
            background: transparent;
            border-color: var(--navy);
            color: var(--navy);
        }
        .btn-back i { color: var(--gold); }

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
            .page-body { grid-template-columns: 1fr; }
            .form-card { position: static; }
            .stats-row { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 600px) {
            .main-nav { padding: 0 16px; }
            .nav-links { display: none; }
            .page-body { padding: 0 16px 40px; }
            .stats-row { grid-template-columns: 1fr; }
            footer { flex-direction: column; text-align: center; }
        }
    </style>
</head>
<body>

<%
    Utilisateur connecte = (Utilisateur) session.getAttribute("utilisateurConnecte");
    if (connecte == null || !"admin".equalsIgnoreCase(connecte.getRole())) {
        response.sendRedirect("index.jsp");
        return;
    }
    Utilisateur utilisateurEdit = (Utilisateur) request.getAttribute("utilisateurEdit");
    List<Utilisateur> utilisateurs = (List<Utilisateur>) request.getAttribute("utilisateurs");
%>

<!-- ===== NAVBAR ===== -->
<nav class="main-nav">
    <a href="index.jsp" class="nav-logo">
        <i class="fa fa-building-columns"></i>
        <span>Hôtel <em>JACKSON</em></span>
    </a>

    <ul class="nav-links">
        <li><a href="index.jsp"><i class="fa fa-house"></i> Accueil</a></li>
        <li><a href="chambres.jsp"><i class="fa fa-bed"></i> Chambres</a></li>
        <li><a href="ReservationServlet"><i class="fa fa-calendar-check"></i> Réservations</a></li>
        <li><a href="GestionChambreServlet"><i class="fa fa-door-open"></i> Gestion Chambres</a></li>
        <li><div class="nav-sep"></div></li>
        <li><a href="GestionUtilisateurServlet" class="admin-link active">
            <i class="fa fa-users-cog"></i> Utilisateurs
        </a></li>
    </ul>

    <div class="nav-auth">
        <div class="user-greeting">
            <i class="fa fa-user-shield"></i>
            Bonjour, <%= connecte.getNom() %>
        </div>
        <a href="LogoutServlet" class="btn-nav btn-nav-danger">
            <i class="fa fa-right-from-bracket"></i> Déconnexion
        </a>
    </div>
</nav>

<!-- ===== PAGE HEADER ===== -->
<div class="page-header">
    <div class="page-header-inner">
        <div class="page-breadcrumb">
            <i class="fa fa-house"></i>
            <a href="index.jsp">Accueil</a>
            <i class="fa fa-chevron-right"></i>
            <span>Gestion des utilisateurs</span>
        </div>
        <h1>
            <i class="fa fa-users"></i>
            Gestion des utilisateurs
        </h1>
        <p>Ajoutez, modifiez ou supprimez les comptes du système hôtelier.</p>
    </div>
</div>

<!-- ===== PAGE BODY ===== -->
<div class="page-body">

    <!-- ── FORM CARD (left) ── -->
    <div class="form-card">
        <div class="form-card-header">
            <i class="fa fa-<%= (utilisateurEdit != null ? "user-pen" : "user-plus") %>"></i>
            <h3><%= (utilisateurEdit != null ? "Modifier l'utilisateur" : "Nouvel utilisateur") %></h3>
        </div>
        <div class="form-card-body">
            <form action="GestionUtilisateurServlet" method="post">
                <input type="hidden" name="idUtilisateur"
                       value="<%= (utilisateurEdit != null ? utilisateurEdit.getIdUtilisateur() : "") %>"/>

                <div class="form-group">
                    <label class="form-label">
                        <i class="fa fa-user"></i> Nom complet
                    </label>
                    <input class="form-input" type="text" name="nom"
                           placeholder="Ex : Jean Dupont"
                           value="<%= (utilisateurEdit != null ? utilisateurEdit.getNom() : "") %>"
                           required/>
                </div>

                <div class="form-group">
                    <label class="form-label">
                        <i class="fa fa-envelope"></i> Adresse email
                    </label>
                    <input class="form-input" type="email" name="email"
                           placeholder="jean@hotel.ht"
                           value="<%= (utilisateurEdit != null ? utilisateurEdit.getEmail() : "") %>"
                           required/>
                </div>

                <div class="form-group">
                    <label class="form-label">
                        <i class="fa fa-lock"></i> Mot de passe
                    </label>
                    <input class="form-input" type="password" name="motDePasse"
                           placeholder="••••••••"
                           value="<%= (utilisateurEdit != null ? utilisateurEdit.getMotDePasse() : "") %>"
                           required/>
                </div>

                <div class="form-group">
                    <label class="form-label">
                        <i class="fa fa-shield-halved"></i> Rôle
                    </label>
                    <div class="role-selector">
                        <label class="role-option <%= (utilisateurEdit != null && "admin".equals(utilisateurEdit.getRole()) ? "selected" : (utilisateurEdit == null ? "" : "")) %>">
                            <input type="radio" name="role" value="admin"
                                   <%= (utilisateurEdit != null && "admin".equals(utilisateurEdit.getRole()) ? "checked" : "") %>
                                   style="display:none" />
                            <i class="fa fa-crown"></i> Admin
                        </label>
                        <label class="role-option <%= (utilisateurEdit != null && "utilisateur".equals(utilisateurEdit.getRole()) ? "selected" : "") %>">
                            <input type="radio" name="role" value="utilisateur"
                                   <%= (utilisateurEdit != null && "utilisateur".equals(utilisateurEdit.getRole()) ? "checked" : "checked") %>
                                   style="display:none" />
                            <i class="fa fa-user"></i> Utilisateur
                        </label>
                    </div>
                </div>

                <button type="submit" class="btn-submit">
                    <i class="fa fa-<%= (utilisateurEdit != null ? "floppy-disk" : "plus") %>"></i>
                    <%= (utilisateurEdit != null ? "Enregistrer les modifications" : "Ajouter l'utilisateur") %>
                </button>
                <% if (utilisateurEdit != null) { %>
                <a href="GestionUtilisateurServlet" class="btn-cancel">
                    <i class="fa fa-xmark"></i> Annuler la modification
                </a>
                <% } %>
            </form>
        </div>
    </div>

    <!-- ── RIGHT COLUMN ── -->
    <div class="right-col">

        <!-- Stats -->
        <%
            int totalUsers = (utilisateurs != null ? utilisateurs.size() : 0);
            int totalAdmins = 0;
            if (utilisateurs != null) {
                for (Utilisateur u : utilisateurs) {
                    if ("admin".equalsIgnoreCase(u.getRole())) totalAdmins++;
                }
            }
            int totalMembres = totalUsers - totalAdmins;
        %>
        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-icon"><i class="fa fa-users"></i></div>
                <div class="stat-info">
                    <strong><%= totalUsers %></strong>
                    <span>Total utilisateurs</span>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fa fa-crown"></i></div>
                <div class="stat-info">
                    <strong><%= totalAdmins %></strong>
                    <span>Administrateurs</span>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fa fa-user"></i></div>
                <div class="stat-info">
                    <strong><%= totalMembres %></strong>
                    <span>Membres</span>
                </div>
            </div>
        </div>

        <!-- Table -->
        <div class="table-card">
            <div class="table-card-header">
                <div class="table-card-header-left">
                    <i class="fa fa-table-list"></i>
                    <h3>Liste des utilisateurs</h3>
                </div>
                <span class="table-count"><%= totalUsers %> compte<%= totalUsers > 1 ? "s" : "" %></span>
            </div>

            <% if (utilisateurs == null || utilisateurs.isEmpty()) { %>
            <div class="empty-state">
                <i class="fa fa-users-slash"></i>
                <p>Aucun utilisateur enregistré pour le moment.</p>
            </div>
            <% } else { %>
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Utilisateur</th>
                        <th>Email</th>
                        <th>Rôle</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <% for (Utilisateur u : utilisateurs) {
                    String initiales = u.getNom().length() >= 2
                        ? u.getNom().substring(0,1).toUpperCase() + u.getNom().substring(u.getNom().lastIndexOf(' ') > 0 ? u.getNom().lastIndexOf(' ')+1 : 1, u.getNom().lastIndexOf(' ') > 0 ? u.getNom().lastIndexOf(' ')+2 : 2).toUpperCase()
                        : u.getNom().substring(0,1).toUpperCase();
                %>
                    <tr>
                        <td><span class="id-pill">#<%= u.getIdUtilisateur() %></span></td>
                        <td>
                            <div class="user-info-cell">
                                <div class="avatar"><%= initiales %></div>
                                <span><%= u.getNom() %></span>
                            </div>
                        </td>
                        <td>
                            <div class="email-cell">
                                <i class="fa fa-at"></i>
                                <%= u.getEmail() %>
                            </div>
                        </td>
                        <td>
                            <% if ("admin".equalsIgnoreCase(u.getRole())) { %>
                                <span class="badge-admin"><i class="fa fa-crown"></i> Admin</span>
                            <% } else { %>
                                <span class="badge-user"><i class="fa fa-user"></i> Membre</span>
                            <% } %>
                        </td>
                        <td>
                            <div class="actions-cell">
                                <a class="btn-edit-row"
                                   href="GestionUtilisateurServlet?action=edit&id=<%= u.getIdUtilisateur() %>">
                                    <i class="fa fa-pen"></i> Modifier
                                </a>
                                <a class="btn-del-row"
                                   href="GestionUtilisateurServlet?action=supprimer&id=<%= u.getIdUtilisateur() %>"
                                   onclick="return confirm('Supprimer cet utilisateur ?')">
                                    <i class="fa fa-trash"></i> Supprimer
                                </a>
                            </div>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
            <% } %>
        </div>

        <div>
            <a class="btn-back" href="dashboard.jsp">
                <i class="fa fa-arrow-left"></i> Retour au tableau de bord
            </a>
        </div>

    </div><!-- end right-col -->
</div><!-- end page-body -->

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
    /* Role selector toggle */
    document.querySelectorAll('.role-option').forEach(opt => {
        opt.addEventListener('click', function() {
            document.querySelectorAll('.role-option').forEach(o => o.classList.remove('selected'));
            this.classList.add('selected');
            this.querySelector('input[type=radio]').checked = true;
        });
    });
</script>

</body>
</html>
