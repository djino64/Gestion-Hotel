package com.gestionhotel.servlet;

import com.gestionhotel.dao.UtilisateurDAO;
import com.gestionhotel.modele.Utilisateur;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/GestionUtilisateurServlet")
public class GestionUtilisateurServlet extends HttpServlet {
    
    private UtilisateurDAO utilisateurDAO = new UtilisateurDAO();
    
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
            
            // Empêcher la suppression de son propre compte
            if (id == u.getId()) {
                request.getSession().setAttribute("message", "Vous ne pouvez pas supprimer votre propre compte");
                request.getSession().setAttribute("messageType", "error");
            } else {
                boolean deleted = utilisateurDAO.supprimer(id);
                if (deleted) {
                    request.getSession().setAttribute("message", "Utilisateur supprimé avec succès");
                    request.getSession().setAttribute("messageType", "success");
                } else {
                    request.getSession().setAttribute("message", "Erreur lors de la suppression");
                    request.getSession().setAttribute("messageType", "error");
                }
            }
            response.sendRedirect("GestionUtilisateurServlet");
            
        } else if ("modifier".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Utilisateur user = utilisateurDAO.trouverParId(id);
            request.setAttribute("utilisateur", user);
            request.getRequestDispatcher("modifierUtilisateur.jsp").forward(request, response);
            
        } else if ("ajouter".equals(action)) {
            request.getRequestDispatcher("ajouterUtilisateur.jsp").forward(request, response);
            
        } else {
            // Lister tous les utilisateurs
            List<Utilisateur> utilisateurs = utilisateurDAO.listerTous();
            request.setAttribute("utilisateurs", utilisateurs);
            request.setAttribute("totalUtilisateurs", utilisateurDAO.compterUtilisateurs());
            request.setAttribute("totalAdmins", utilisateurDAO.compterAdministrateurs());
            request.getRequestDispatcher("gestionUtilisateurs.jsp").forward(request, response);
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
            String nom = request.getParameter("nom");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String role = request.getParameter("role");
            
            // Vérifier si l'email existe déjà
            if (utilisateurDAO.emailExiste(email)) {
                request.getSession().setAttribute("message", "Cet email est déjà utilisé");
                request.getSession().setAttribute("messageType", "error");
                response.sendRedirect("GestionUtilisateurServlet?action=ajouter");
                return;
            }
            
            Utilisateur newUser = new Utilisateur(nom, email, password, role);
            boolean added = utilisateurDAO.ajouter(newUser);
            
            if (added) {
                request.getSession().setAttribute("message", "Utilisateur ajouté avec succès");
                request.getSession().setAttribute("messageType", "success");
            } else {
                request.getSession().setAttribute("message", "Erreur lors de l'ajout");
                request.getSession().setAttribute("messageType", "error");
            }
            response.sendRedirect("GestionUtilisateurServlet");
            
        } else if ("modifier".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String nom = request.getParameter("nom");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String role = request.getParameter("role");
            
            Utilisateur user = utilisateurDAO.trouverParId(id);
            if (user != null) {
                user.setNom(nom);
                user.setEmail(email);
                if (password != null && !password.trim().isEmpty()) {
                    user.setMotDePasse(password);
                }
                user.setRole(role);
                
                boolean updated = utilisateurDAO.modifier(user);
                if (updated) {
                    request.getSession().setAttribute("message", "Utilisateur modifié avec succès");
                    request.getSession().setAttribute("messageType", "success");
                } else {
                    request.getSession().setAttribute("message", "Erreur lors de la modification");
                    request.getSession().setAttribute("messageType", "error");
                }
            }
            response.sendRedirect("GestionUtilisateurServlet");
        }
    }
}