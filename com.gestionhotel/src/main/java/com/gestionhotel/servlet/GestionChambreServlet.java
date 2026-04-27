package com.gestionhotel.servlet;

import com.gestionhotel.dao.ChambreDAO;
import com.gestionhotel.modele.Chambre;
import com.gestionhotel.modele.Utilisateur;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/GestionChambreServlet")
public class GestionChambreServlet extends HttpServlet {
    
    private ChambreDAO chambreDAO = new ChambreDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Vérifier si l'utilisateur est admin
        Utilisateur u = (Utilisateur) request.getSession().getAttribute("utilisateurConnecte");
        if (u == null || !"admin".equalsIgnoreCase(u.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("supprimer".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean deleted = chambreDAO.supprimer(id);
            if (deleted) {
                request.getSession().setAttribute("message", "Chambre supprimée avec succès");
                request.getSession().setAttribute("messageType", "success");
            } else {
                request.getSession().setAttribute("message", "Erreur lors de la suppression");
                request.getSession().setAttribute("messageType", "error");
            }
            response.sendRedirect("GestionChambreServlet");
            
        } else if ("modifier".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Chambre chambre = chambreDAO.trouverParId(id);
            request.setAttribute("chambre", chambre);
            request.getRequestDispatcher("modifierChambre.jsp").forward(request, response);
            
        } else if ("ajouter".equals(action)) {
            request.getRequestDispatcher("ajouterChambre.jsp").forward(request, response);
            
        } else if ("voir".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Chambre chambre = chambreDAO.trouverParId(id);
            request.setAttribute("chambre", chambre);
            request.getRequestDispatcher("voirChambre.jsp").forward(request, response);
            
        } else {
            // Lister toutes les chambres
            List<Chambre> chambres = chambreDAO.listerToutes();
            request.setAttribute("chambres", chambres);
            
            // Statistiques
            request.setAttribute("totalChambres", chambreDAO.compterChambres());
            request.setAttribute("disponibles", chambreDAO.compterDisponibles());
            request.setAttribute("occupees", chambreDAO.compterOccupees());
            request.setAttribute("reservees", chambreDAO.compterReservees());
            
            request.getRequestDispatcher("gestionChambres.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Vérifier si l'utilisateur est admin
        Utilisateur u = (Utilisateur) request.getSession().getAttribute("utilisateurConnecte");
        if (u == null || !"admin".equalsIgnoreCase(u.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("ajouter".equals(action)) {
            String numero = request.getParameter("numero");
            String type = request.getParameter("type");
            double prix = Double.parseDouble(request.getParameter("prix"));
            String etat = request.getParameter("etat");
            
            // Vérifier si le numéro de chambre existe déjà
            Chambre existing = chambreDAO.trouverParNumero(numero);
            if (existing != null) {
                request.getSession().setAttribute("message", "Le numéro de chambre existe déjà !");
                request.getSession().setAttribute("messageType", "error");
                response.sendRedirect("GestionChambreServlet?action=ajouter");
                return;
            }
            
            Chambre chambre = new Chambre(numero, type, prix, etat);
            boolean added = chambreDAO.ajouter(chambre);
            
            if (added) {
                request.getSession().setAttribute("message", "Chambre ajoutée avec succès");
                request.getSession().setAttribute("messageType", "success");
            } else {
                request.getSession().setAttribute("message", "Erreur lors de l'ajout");
                request.getSession().setAttribute("messageType", "error");
            }
            response.sendRedirect("GestionChambreServlet");
            
        } else if ("modifier".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String numero = request.getParameter("numero");
            String type = request.getParameter("type");
            double prix = Double.parseDouble(request.getParameter("prix"));
            String etat = request.getParameter("etat");
            
            Chambre chambre = new Chambre(id, numero, type, prix, etat);
            boolean updated = chambreDAO.modifier(chambre);
            
            if (updated) {
                request.getSession().setAttribute("message", "Chambre modifiée avec succès");
                request.getSession().setAttribute("messageType", "success");
            } else {
                request.getSession().setAttribute("message", "Erreur lors de la modification");
                request.getSession().setAttribute("messageType", "error");
            }
            response.sendRedirect("GestionChambreServlet");
        }
    }
}