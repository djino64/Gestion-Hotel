package com.gestionhotel.service;

import com.gestionhotel.modele.Utilisateur;

import java.util.ArrayList;
import java.util.List;

public class UtilisateurService {

    private static List<Utilisateur> utilisateurs = new ArrayList<>();

    // Initialisation avec un admin par défaut
    static {
        utilisateurs.add(new Utilisateur("Admin", "admin@hotel.com", "admin123", "admin"));
    }

    // Ajouter un utilisateur (inscription)
    public void ajouterUtilisateur(Utilisateur u) {
        utilisateurs.add(u);
    }

    // Vérifier connexion
    public Utilisateur verifierConnexion(String email, String motDePasse) {
        if (email == null || motDePasse == null) return null;

        for (Utilisateur u : utilisateurs) {
            if (email.equalsIgnoreCase(u.getEmail()) && motDePasse.equals(u.getMotDePasse())) {
                return u;
            }
        }
        return null;
    }

    // Vérifier si un email existe déjà
    public boolean emailExiste(String email) {
        for (Utilisateur u : utilisateurs) {
            if (email.equalsIgnoreCase(u.getEmail())) return true;
        }
        return false;
    }
}