package com.gestionhotel.servlet;

import com.gestionhotel.dao.ChambreDAO;
import com.gestionhotel.dao.ReservationDAO;
import com.gestionhotel.dao.UtilisateurDAO;
import com.gestionhotel.modele.Utilisateur;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {
    
    private ChambreDAO chambreDAO = new ChambreDAO();
    private ReservationDAO reservationDAO = new ReservationDAO();
    private UtilisateurDAO utilisateurDAO = new UtilisateurDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Vérifier si l'utilisateur est connecté
        Utilisateur u = (Utilisateur) request.getSession().getAttribute("utilisateurConnecte");
        if (u == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Statistiques générales
        request.setAttribute("totalChambres", chambreDAO.compterChambres());
        request.setAttribute("chambresDisponibles", chambreDAO.compterDisponibles());
        request.setAttribute("chambresOccupees", chambreDAO.compterOccupees());
        request.setAttribute("chambresReservees", chambreDAO.compterReservees());
        
        // Statistiques financières
        request.setAttribute("totalSemaine", reservationDAO.calculerTotalSemaine());
        request.setAttribute("totalMois", reservationDAO.calculerTotalMois());
        request.setAttribute("nbReservationsSemaine", reservationDAO.compterReservationsSemaine());
        request.setAttribute("nbReservationsMois", reservationDAO.compterReservationsMois());
        
        // Réservations actives
        request.setAttribute("reservationsActives", reservationDAO.listerActives());
        
        // Si admin, ajouter des stats supplémentaires
        if ("admin".equalsIgnoreCase(u.getRole())) {
            request.setAttribute("totalUtilisateurs", utilisateurDAO.compterUtilisateurs());
            request.setAttribute("totalAdmins", utilisateurDAO.compterAdministrateurs());
            request.setAttribute("tousUtilisateurs", utilisateurDAO.listerTous());
        }
        
        // Réservations de l'utilisateur
        request.setAttribute("mesReservations", reservationDAO.listerParUtilisateur(u.getId()));
        
        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}