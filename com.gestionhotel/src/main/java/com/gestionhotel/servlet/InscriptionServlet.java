package com.gestionhotel.servlet;

import com.gestionhotel.dao.UtilisateurDAO;
import com.gestionhotel.modele.Utilisateur;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/InscriptionServlet")
public class InscriptionServlet extends HttpServlet {
    
    private UtilisateurDAO utilisateurDAO = new UtilisateurDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String nom = request.getParameter("nom");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        
        // Vérifier que les mots de passe correspondent
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Les mots de passe ne correspondent pas");
            request.getRequestDispatcher("inscription.jsp").forward(request, response);
            return;
        }
        
        // Vérifier si l'email existe déjà
        if (utilisateurDAO.emailExiste(email)) {
            request.setAttribute("error", "Cet email est déjà utilisé");
            request.getRequestDispatcher("inscription.jsp").forward(request, response);
            return;
        }
        
        // Créer le nouvel utilisateur (par défaut rôle 'user')
        Utilisateur newUser = new Utilisateur(nom, email, password, "user");
        boolean added = utilisateurDAO.ajouter(newUser);
        
        if (added) {
            request.setAttribute("success", "Inscription réussie ! Vous pouvez maintenant vous connecter");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Erreur lors de l'inscription");
            request.getRequestDispatcher("inscription.jsp").forward(request, response);
        }
    }
}