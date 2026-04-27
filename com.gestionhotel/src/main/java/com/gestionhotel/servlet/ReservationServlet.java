package com.gestionhotel.servlet;

import com.gestionhotel.dao.ChambreDAO;
import com.gestionhotel.dao.ReservationDAO;
import com.gestionhotel.modele.Chambre;
import com.gestionhotel.modele.Reservation;
import com.gestionhotel.modele.Utilisateur;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

@WebServlet("/ReservationServlet")
public class ReservationServlet extends HttpServlet {
    
    private ReservationDAO reservationDAO = new ReservationDAO();
    private ChambreDAO chambreDAO = new ChambreDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Vérifier si l'utilisateur est connecté
        Utilisateur u = (Utilisateur) request.getSession().getAttribute("utilisateurConnecte");
        if (u == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("annuler".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean cancelled = reservationDAO.annuler(id);
            
            if (cancelled) {
                request.getSession().setAttribute("message", "Réservation annulée avec succès");
                request.getSession().setAttribute("messageType", "success");
            } else {
                request.getSession().setAttribute("message", "Erreur lors de l'annulation");
                request.getSession().setAttribute("messageType", "error");
            }
            response.sendRedirect("ReservationServlet");
            
        } else if ("nouvelle".equals(action)) {
            // Afficher le formulaire de réservation avec les chambres disponibles
            List<Chambre> chambresDisponibles = chambreDAO.listerDisponibles();
            request.setAttribute("chambres", chambresDisponibles);
            request.getRequestDispatcher("nouvelleReservation.jsp").forward(request, response);
            
        } else if ("details".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Reservation reservation = reservationDAO.trouverParId(id);
            Chambre chambre = chambreDAO.trouverParId(reservation.getIdChambre());
            request.setAttribute("reservation", reservation);
            request.setAttribute("chambre", chambre);
            request.getRequestDispatcher("detailsReservation.jsp").forward(request, response);
            
        } else {
            // Lister les réservations selon le rôle
            List<Reservation> reservations;
            if ("admin".equalsIgnoreCase(u.getRole())) {
                reservations = reservationDAO.listerToutes();
                request.setAttribute("isAdmin", true);
            } else {
                reservations = reservationDAO.listerParUtilisateur(u.getId());
                request.setAttribute("isAdmin", false);
            }
            
            request.setAttribute("reservations", reservations);
            request.getRequestDispatcher("mesReservations.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Vérifier si l'utilisateur est connecté
        Utilisateur u = (Utilisateur) request.getSession().getAttribute("utilisateurConnecte");
        if (u == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("reserver".equals(action)) {
            int chambreId = Integer.parseInt(request.getParameter("chambreId"));
            int utilisateurId = u.getId();
            LocalDate dateDebut = LocalDate.parse(request.getParameter("dateDebut"));
            LocalDate dateFin = LocalDate.parse(request.getParameter("dateFin"));
            
            // Vérifier que les dates sont valides
            if (dateDebut.isBefore(LocalDate.now())) {
                request.getSession().setAttribute("message", "La date de début ne peut pas être dans le passé");
                request.getSession().setAttribute("messageType", "error");
                response.sendRedirect("ReservationServlet?action=nouvelle");
                return;
            }
            
            if (dateFin.isBefore(dateDebut)) {
                request.getSession().setAttribute("message", "La date de fin doit être après la date de début");
                request.getSession().setAttribute("messageType", "error");
                response.sendRedirect("ReservationServlet?action=nouvelle");
                return;
            }
            
            // Vérifier la disponibilité
            if (reservationDAO.isChambreDisponible(chambreId, dateDebut, dateFin)) {
                // Calculer le montant total
                double montantTotal = reservationDAO.calculerMontantTotal(chambreId, dateDebut, dateFin);
                
                Reservation reservation = new Reservation(chambreId, utilisateurId, dateDebut, dateFin, "confirmee");
                boolean added = reservationDAO.ajouter(reservation);
                
                if (added) {
                    request.getSession().setAttribute("message", "Réservation effectuée avec succès ! Montant total: " + montantTotal + " $");
                    request.getSession().setAttribute("messageType", "success");
                } else {
                    request.getSession().setAttribute("message", "Erreur lors de la réservation");
                    request.getSession().setAttribute("messageType", "error");
                }
            } else {
                request.getSession().setAttribute("message", "Désolé, cette chambre n'est pas disponible pour les dates choisies");
                request.getSession().setAttribute("messageType", "error");
            }
            response.sendRedirect("ReservationServlet");
            
        } else if ("adminModifier".equals(action) && "admin".equalsIgnoreCase(u.getRole())) {
            int id = Integer.parseInt(request.getParameter("id"));
            String etat = request.getParameter("etat");
            
            Reservation reservation = reservationDAO.trouverParId(id);
            if (reservation != null) {
                reservation.setEtat(etat);
                boolean updated = false;
                
                if ("annulee".equals(etat)) {
                    updated = reservationDAO.annuler(id);
                } else if ("confirmee".equals(etat)) {
                    updated = reservationDAO.confirmer(id);
                } else if ("terminee".equals(etat)) {
                    updated = reservationDAO.terminer(id);
                }
                
                if (updated) {
                    request.getSession().setAttribute("message", "Statut de la réservation mis à jour");
                    request.getSession().setAttribute("messageType", "success");
                } else {
                    request.getSession().setAttribute("message", "Erreur lors de la mise à jour");
                    request.getSession().setAttribute("messageType", "error");
                }
            }
            response.sendRedirect("ReservationServlet");
        }
    }
}