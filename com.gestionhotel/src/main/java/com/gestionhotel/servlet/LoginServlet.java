package com.gestionhotel.servlet;

import com.gestionhotel.dao.UtilisateurDAO;
import com.gestionhotel.modele.Utilisateur;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private UtilisateurDAO utilisateurDAO = new UtilisateurDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("motDePasse"); // ← nom du champ dans login.jsp

        Utilisateur utilisateur = utilisateurDAO.connecter(email, password); // ← méthode correcte

        if (utilisateur != null) {
            HttpSession session = request.getSession();
            session.setAttribute("utilisateurConnecte", utilisateur);

            // Redirection selon le rôle
            if ("admin".equalsIgnoreCase(utilisateur.getRole())) {
                response.sendRedirect("gestionAdmin.jsp");
            } else {
                response.sendRedirect("index.jsp");
            }
        } else {
            request.setAttribute("erreur", "Email ou mot de passe incorrect.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}