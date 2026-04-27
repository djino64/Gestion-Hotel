<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionhotel.modele.Reservation" %>
<%@ page import="com.gestionhotel.modele.Utilisateur" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes Réservations — Hôtel Royal</title>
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

        .nav-auth {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-greeting {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--gold-light);
            font-size: 13px;
            font-weight: 600;
        }

        .user-avatar {
            width: 30px;
            height: 30px;
            background: var(--gold);
            color: var(--navy);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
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
            border: 1.5px solid rgba(255,255,255,0.3);
            color: rgba(255,255,255,0.75);
            background: transparent;
        }

        .btn-nav:hover { background: rgba(255,255,255,0.1); color: white; }

        /* ===== BANNIÈRE MINI ===== */
        .banner {
            position: relative;
            height: 220px;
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
            background: linear-gradient(180deg, rgba(13,27,42,0.6) 0%, rgba(13,27,42,0.8) 100%);
        }

        .banner-content {
            position: relative;
            z-index: 2;
            animation: fadeUp 0.7s ease both;
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(20px); }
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
            margin-bottom: 12px;
        }

        .banner h1 {
            font-family: 'Playfair Display', serif;
            font-size: 38px;
            color: white;
        }

        /* ===== CONTENU PRINCIPAL ===== */
        .content {
            max-width: 1050px;
            margin: 40px auto;
            padding: 0 24px;
        }

        /* ===== SECTION TITRE ===== */
        .section-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
        }

        .section-title i {
            color: var(--gold);
            font-size: 18px;
        }

        .section-title h2 {
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            color: var(--navy);
        }

        .section-title .line {
            flex: 1;
            height: 1px;
            background: linear-gradient(90deg, rgba(201,168,76,0.4), transparent);
        }

        /* ===== FORMULAIRE DE RÉSERVATION ===== */
        .reservation-form {
            background: var(--navy);
            border-radius: 10px;
            padding: 32px 36px;
            margin-bottom: 40px;
            border: 1px solid rgba(201,168,76,0.2);
            position: relative;
            overflow: hidden;
        }

        .reservation-form::after {
            content: "";
            position: absolute;
            width: 280px;
            height: 280px;
            border: 1px solid rgba(201,168,76,0.06);
            border-radius: 50%;
            top: -80px;
            right: -60px;
            pointer-events: none;
        }

        .form-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 24px;
        }

        .form-title i { color: var(--gold); font-size: 20px; }

        .form-title h2 {
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            color: white;
        }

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

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr auto;
            gap: 16px;
            align-items: end;
        }

        .field-group { display: flex; flex-direction: column; }

        .field-group label {
            font-size: 11px;
            font-weight: 700;
            color: rgba(255,255,255,0.45);
            letter-spacing: 1.5px;
            text-transform: uppercase;
            margin-bottom: 8px;
        }

        .field-wrap { position: relative; }

        .field-wrap i.field-icon {
            position: absolute;
            left: 13px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gold);
            font-size: 13px;
            pointer-events: none;
        }

        .field-wrap input {
            width: 100%;
            padding: 13px 14px 13px 38px;
            background: rgba(255,255,255,0.06);
            border: 1.5px solid rgba(201,168,76,0.2);
            border-radius: 6px;
            color: white;
            font-family: 'Raleway', sans-serif;
            font-size: 14px;
            outline: none;
            transition: border-color 0.25s, background 0.25s;
        }

        .field-wrap input::-webkit-calendar-picker-indicator { filter: invert(0.6); }
        .field-wrap input::placeholder { color: rgba(255,255,255,0.2); }

        .field-wrap input:focus {
            border-color: var(--gold);
            background: rgba(201,168,76,0.07);
        }

        .btn-submit {
            padding: 13px 26px;
            background: var(--gold);
            color: var(--navy);
            border: none;
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.25s;
            white-space: nowrap;
        }

        .btn-submit:hover {
            background: var(--gold-light);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(201,168,76,0.3);
        }

        /* ===== TABLEAU ===== */
        .table-wrapper {
            background: var(--white);
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.07);
            border: 1px solid rgba(201,168,76,0.12);
            margin-bottom: 24px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead tr {
            background: var(--navy);
        }

        thead th {
            padding: 14px 18px;
            text-align: left;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            color: rgba(255,255,255,0.6);
        }

        thead th:first-child { color: var(--gold); }

        tbody tr {
            border-bottom: 1px solid rgba(0,0,0,0.05);
            transition: background 0.2s;
        }

        tbody tr:last-child { border-bottom: none; }

        tbody tr:hover { background: var(--gold-pale); }

        tbody td {
            padding: 15px 18px;
            font-size: 14px;
            color: var(--text-dark);
        }

        .id-badge {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 32px;
            height: 32px;
            background: rgba(13,27,42,0.07);
            border-radius: 50%;
            font-size: 12px;
            font-weight: 700;
            color: var(--navy-mid);
        }

        .chambre-info {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .chambre-info i { color: var(--gold); font-size: 14px; }

        .date-cell {
            display: flex;
            align-items: center;
            gap: 7px;
            color: var(--text-muted);
            font-size: 13.5px;
        }

        .date-cell i { color: var(--gold); font-size: 12px; }

        /* Badges état */
        .pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 12px;
            font-weight: 700;
            padding: 5px 12px;
            border-radius: 4px;
            letter-spacing: 0.5px;
        }

        .pill-ok {
            background: rgba(46,204,113,0.12);
            color: #1a7a3c;
            border: 1px solid rgba(46,204,113,0.3);
        }

        .pill-cancel {
            background: rgba(220,53,69,0.1);
            color: #b02a37;
            border: 1px solid rgba(220,53,69,0.25);
        }

        /* Bouton annuler */
        .btn-annuler {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 7px 14px;
            border: 1.5px solid rgba(220,53,69,0.35);
            color: #c0392b;
            border-radius: 5px;
            text-decoration: none;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            transition: all 0.25s;
        }

        .btn-annuler:hover {
            background: rgba(220,53,69,0.08);
            border-color: #c0392b;
        }

        .btn-disabled {
            color: #ccc;
            font-size: 18px;
            padding-left: 6px;
        }

        /* Vide */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }

        .empty-icon {
            width: 70px;
            height: 70px;
            background: rgba(201,168,76,0.1);
            border: 2px dashed rgba(201,168,76,0.3);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 18px;
        }

        .empty-icon i { color: var(--gold); font-size: 26px; }

        .empty-state p {
            color: var(--text-muted);
            font-size: 15px;
            margin-bottom: 6px;
        }

        .empty-state small {
            color: #bbb;
            font-size: 13px;
        }

        /* Bouton retour */
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 11px 22px;
            background: var(--navy);
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.5px;
            transition: all 0.25s;
            border: 1.5px solid transparent;
        }

        .btn-back:hover {
            background: transparent;
            border-color: var(--navy);
            color: var(--navy);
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
            margin-top: 50px;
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

        /* ===== RESPONSIVE ===== */
        @media (max-width: 900px) {
            .form-grid { grid-template-columns: 1fr 1fr; }
            .btn-submit { width: 100%; justify-content: center; }
        }

        @media (max-width: 600px) {
            .main-nav { padding: 0 16px; }
            .nav-links { display: none; }
            .form-grid { grid-template-columns: 1fr; }
            .reservation-form { padding: 24px 20px; }
            .content { padding: 0 16px; }
            footer { flex-direction: column; text-align: center; }
            table { font-size: 12px; }
            thead th, tbody td { padding: 10px 12px; }
        }
    </style>
</head>
<body>

<%
    Utilisateur u = (Utilisateur) session.getAttribute("utilisateurConnecte");
    if (u == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!-- ===== NAVBAR ===== -->
<nav class="main-nav">
    <a href="index.jsp" class="nav-logo">
        <i class="fa fa-building-columns"></i>
        <span>Hôtel <em>Royal</em></span>
    </a>

    <ul class="nav-links">
        <li><a href="index.jsp"><i class="fa fa-house"></i> Accueil</a></li>
        <li><a href="chambres.jsp"><i class="fa fa-bed"></i> Chambres</a></li>
        <li><a href="ReservationServlet" class="active"><i class="fa fa-calendar-check"></i> Réservations</a></li>
        <li><a href="aPropos.jsp"><i class="fa fa-circle-info"></i> À propos</a></li>
        <li><a href="contact.jsp"><i class="fa fa-envelope"></i> Contact</a></li>
        <% if ("admin".equalsIgnoreCase(u.getRole())) { %>
            <li><div class="nav-sep"></div></li>
            <li><a href="GestionChambreServlet" class="admin-link"><i class="fa fa-shield-halved"></i> Admin</a></li>
        <% } %>
    </ul>

    <div class="nav-auth">
        <div class="user-greeting">
            <div class="user-avatar"><i class="fa fa-user" style="font-size:12px;"></i></div>
            <%= u.getNom() %>
        </div>
        <a href="LogoutServlet" class="btn-nav">
            <i class="fa fa-right-from-bracket"></i> Déconnexion
        </a>
    </div>
</nav>

<!-- ===== BANNIÈRE ===== -->
<div class="banner">
    <div class="banner-content">
        <span class="banner-tag"><i class="fa fa-calendar-check"></i> &nbsp; Espace client</span>
        <h1>Mes Réservations</h1>
    </div>
</div>

<!-- ===== CONTENU ===== -->
<div class="content">

    <!-- Formulaire nouvelle réservation -->
    <div class="reservation-form">
        <div class="form-title">
            <i class="fa fa-calendar-plus"></i>
            <h2>Nouvelle réservation</h2>
        </div>

        <% String erreur = (String) request.getAttribute("erreur");
           if (erreur != null) { %>
        <div class="error-box">
            <i class="fa fa-circle-exclamation"></i>
            <span><%= erreur %></span>
        </div>
        <% } %>

        <form action="ReservationServlet" method="post">
            <div class="form-grid">

                <div class="field-group">
                    <label><i class="fa fa-door-open" style="margin-right:5px;"></i> Numéro de chambre</label>
                    <div class="field-wrap">
                        <i class="fa fa-hashtag field-icon"></i>
                        <input type="number" name="idChambre" min="1" placeholder="Ex : 101" required/>
                    </div>
                </div>

                <div class="field-group">
                    <label><i class="fa fa-calendar" style="margin-right:5px;"></i> Date d'arrivée</label>
                    <div class="field-wrap">
                        <i class="fa fa-calendar-day field-icon"></i>
                        <input type="date" name="dateDebut" required/>
                    </div>
                </div>

                <div class="field-group">
                    <label><i class="fa fa-calendar" style="margin-right:5px;"></i> Date de départ</label>
                    <div class="field-wrap">
                        <i class="fa fa-calendar-week field-icon"></i>
                        <input type="date" name="dateFin" required/>
                    </div>
                </div>

                <button type="submit" class="btn-submit">
                    <i class="fa fa-check"></i> Réserver
                </button>

            </div>
        </form>
    </div>

    <!-- Liste des réservations -->
    <div class="section-title">
        <i class="fa fa-list-check"></i>
        <h2>Historique de mes réservations</h2>
        <div class="line"></div>
    </div>

    <%
        List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
        if (reservations == null || reservations.isEmpty()) {
    %>
    <div class="table-wrapper">
        <div class="empty-state">
            <div class="empty-icon"><i class="fa fa-calendar-xmark"></i></div>
            <p>Aucune réservation trouvée</p>
            <small>Utilisez le formulaire ci-dessus pour effectuer votre première réservation.</small>
        </div>
    </div>
    <%
        } else {
    %>
    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th><i class="fa fa-bed" style="color:var(--gold);margin-right:5px;"></i> Chambre</th>
                    <th><i class="fa fa-calendar-day" style="color:var(--gold);margin-right:5px;"></i> Arrivée</th>
                    <th><i class="fa fa-calendar-week" style="color:var(--gold);margin-right:5px;"></i> Départ</th>
                    <th>État</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <% for (Reservation r : reservations) { %>
                <tr>
                    <td><span class="id-badge"><%= r.getIdReservation() %></span></td>
                    <td>
                        <div class="chambre-info">
                            <i class="fa fa-door-open"></i>
                            Chambre #<%= r.getIdChambre() %>
                        </div>
                    </td>
                    <td>
                        <div class="date-cell">
                            <i class="fa fa-plane-arrival"></i>
                            <%= r.getDateDebut() %>
                        </div>
                    </td>
                    <td>
                        <div class="date-cell">
                            <i class="fa fa-plane-departure"></i>
                            <%= r.getDateFin() %>
                        </div>
                    </td>
                    <td>
                        <% if ("CONFIRMEE".equals(r.getEtat())) { %>
                            <span class="pill pill-ok">
                                <i class="fa fa-circle-check"></i> Confirmée
                            </span>
                        <% } else { %>
                            <span class="pill pill-cancel">
                                <i class="fa fa-circle-xmark"></i> Annulée
                            </span>
                        <% } %>
                    </td>
                    <td>
                        <% if ("CONFIRMEE".equals(r.getEtat())) { %>
                            <a class="btn-annuler"
                               href="ReservationServlet?action=annuler&id=<%= r.getIdReservation() %>"
                               onclick="return confirm('Confirmer l\'annulation de cette réservation ?')">
                                <i class="fa fa-xmark"></i> Annuler
                            </a>
                        <% } else { %>
                            <span class="btn-disabled">—</span>
                        <% } %>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <% } %>

    <a class="btn-back" href="index.jsp">
        <i class="fa fa-arrow-left"></i> Retour à l'accueil
    </a>

</div>

<!-- ===== FOOTER ===== -->
<footer>
    <a href="index.jsp" class="footer-logo">
        <i class="fa fa-building-columns"></i>
        <span>Hôtel JACKSON</span>
    </a>
    <p>&copy; 2026 Hôtel Royal Booking System — Tous droits réservés</p>
    <p style="color:rgba(255,255,255,0.25); font-size:11px;">Connecté en tant que <%= u.getNom() %></p>
</footer>

</body>
</html>
