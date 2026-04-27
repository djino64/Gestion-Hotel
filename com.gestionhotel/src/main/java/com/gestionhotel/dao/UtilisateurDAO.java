package com.gestionhotel.dao;

import com.gestionhotel.modele.Utilisateur;
import com.gestionhotel.util.*;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * UtilisateurDAO.java
 * EMPLACEMENT : src/main/java/com/gestionhotel/dao/UtilisateurDAO.java
 */
public class UtilisateurDAO {

    /** Authentifie un utilisateur par email + mot de passe */
    public Utilisateur connecter(String email, String motDePasse) {
        String sql = "SELECT * FROM utilisateurs WHERE email = ? AND mot_de_passe = ?";
        try (Connection con = DBConnection.getConnection(); 	//DBConnexion.getConnexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, motDePasse);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapUtilisateur(rs);
        } catch (SQLException e) {
            System.err.println("Erreur connexion utilisateur : " + e.getMessage());
        }
        return null;
    }

    /** Inscrit un nouvel utilisateur */
    public boolean inscrire(Utilisateur u) {
        String sql = "INSERT INTO utilisateurs (nom, email, mot_de_passe, role) VALUES (?, ?, ?, 'client')";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, u.getNom());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getMotDePasse());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Erreur inscription : " + e.getMessage());
        }
        return false;
    }

    /** Vérifie si un email est déjà utilisé */
    public boolean emailExiste(String email) {
        String sql = "SELECT id FROM utilisateurs WHERE email = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            return ps.executeQuery().next();
        } catch (SQLException e) {
            System.err.println("Erreur vérification email : " + e.getMessage());
        }
        return false;
    }

    /** Liste tous les utilisateurs (admin) */
    public List<Utilisateur> listerTous() {
        List<Utilisateur> liste = new ArrayList<>();
        String sql = "SELECT * FROM utilisateurs ORDER BY date_creation DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) liste.add(mapUtilisateur(rs));
        } catch (SQLException e) {
            System.err.println("Erreur liste utilisateurs : " + e.getMessage());
        }
        return liste;
    }

    /** Supprime un utilisateur par son id */
    public boolean supprimer(int id) {
        String sql = "DELETE FROM utilisateurs WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Erreur suppression utilisateur : " + e.getMessage());
        }
        return false;
    }

    /** Compte total des clients (role = 'client') */
    public int compterClients() {
        String sql = "SELECT COUNT(*) FROM utilisateurs WHERE role = 'client'";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("Erreur comptage clients : " + e.getMessage());
        }
        return 0;
    }

    /** Compte total de tous les utilisateurs */
    public int compterTous() {
        String sql = "SELECT COUNT(*) FROM utilisateurs";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("Erreur comptage utilisateurs : " + e.getMessage());
        }
        return 0;
    }

    /** Mapping ResultSet → objet Utilisateur */
    private Utilisateur mapUtilisateur(ResultSet rs) throws SQLException {
        Utilisateur u = new Utilisateur();
        u.setId(rs.getInt("id"));
        u.setNom(rs.getString("nom"));
        u.setEmail(rs.getString("email"));
        u.setMotDePasse(rs.getString("mot_de_passe"));
        u.setRole(rs.getString("role"));
        return u;
    }
}