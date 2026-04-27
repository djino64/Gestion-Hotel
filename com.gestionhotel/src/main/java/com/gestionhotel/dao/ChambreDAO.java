package com.gestionhotel.dao;

import com.gestionhotel.modele.Chambre;
import com.gestionhotel.util.*;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * ChambreDAO.java
 * EMPLACEMENT : src/main/java/com/gestionhotel/dao/ChambreDAO.java
 */
public class ChambreDAO {

    /** Liste toutes les chambres */
    public List<Chambre> listerToutes() {
        List<Chambre> liste = new ArrayList<>();
        String sql = "SELECT * FROM chambres ORDER BY numero";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) liste.add(mapChambre(rs));
        } catch (SQLException e) {
            System.err.println("Erreur liste chambres : " + e.getMessage());
        }
        return liste;
    }

    /** Liste uniquement les chambres disponibles */
    public List<Chambre> listerDisponibles() {
        List<Chambre> liste = new ArrayList<>();
        String sql = "SELECT * FROM chambres WHERE etat = 'disponible' ORDER BY prix";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) liste.add(mapChambre(rs));
        } catch (SQLException e) {
            System.err.println("Erreur liste chambres disponibles : " + e.getMessage());
        }
        return liste;
    }

    /** Trouve une chambre par son id */
    public Chambre trouverParId(int id) {
        String sql = "SELECT * FROM chambres WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapChambre(rs);
        } catch (SQLException e) {
            System.err.println("Erreur chambre par id : " + e.getMessage());
        }
        return null;
    }

    /** Trouve une chambre par son numéro */
    public Chambre trouverParNumero(String numero) {
        String sql = "SELECT * FROM chambres WHERE numero = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, numero);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapChambre(rs);
        } catch (SQLException e) {
            System.err.println("Erreur chambre par numéro : " + e.getMessage());
        }
        return null;
    }

    /** Ajoute une nouvelle chambre */
    public boolean ajouter(Chambre c) {
        String etat = c.getEtat() != null ? c.getEtat() : "disponible";
        String sql  = "INSERT INTO chambres (numero, type, prix, etat, description, disponible) VALUES (?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getNumero());
            ps.setString(2, c.getType());
            ps.setDouble(3, c.getPrix());
            ps.setString(4, etat);
            ps.setString(5, c.getDescription() != null ? c.getDescription() : "");
            ps.setBoolean(6, "disponible".equalsIgnoreCase(etat));
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Erreur ajout chambre : " + e.getMessage());
        }
        return false;
    }

    /** Modifie une chambre existante */
    public boolean modifier(Chambre c) {
        String etat = c.getEtat() != null ? c.getEtat() : "disponible";
        String sql  = "UPDATE chambres SET numero=?, type=?, prix=?, etat=?, description=?, disponible=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getNumero());
            ps.setString(2, c.getType());
            ps.setDouble(3, c.getPrix());
            ps.setString(4, etat);
            ps.setString(5, c.getDescription() != null ? c.getDescription() : "");
            ps.setBoolean(6, "disponible".equalsIgnoreCase(etat));
            ps.setInt(7, c.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Erreur modification chambre : " + e.getMessage());
        }
        return false;
    }

    /** Supprime une chambre */
    public boolean supprimer(int id) {
        String sql = "DELETE FROM chambres WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Erreur suppression chambre : " + e.getMessage());
        }
        return false;
    }

    // ================================================================
    // STATISTIQUES — toutes les méthodes appelées par GestionChambreServlet
    // ================================================================

    /** Compte TOUTES les chambres */
    public int compterChambres() {
        return compter("SELECT COUNT(*) FROM chambres");
    }

    /** Alias */
    public int compterToutes() {
        return compterChambres();
    }

    /** Chambres avec etat = 'disponible' */
    public int compterDisponibles() {
        return compter("SELECT COUNT(*) FROM chambres WHERE etat = 'disponible'");
    }

    /** Chambres avec etat = 'occupee' */
    public int compterOccupees() {
        return compter("SELECT COUNT(*) FROM chambres WHERE etat = 'occupee'");
    }

    /** Chambres avec etat = 'reservee' */
    public int compterReservees() {
        return compter("SELECT COUNT(*) FROM chambres WHERE etat = 'reservee'");
    }

    /** Utilitaire interne : exécute un COUNT et retourne le résultat */
    private int compter(String sql) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("Erreur comptage : " + e.getMessage());
        }
        return 0;
    }

    /** Mapping ResultSet → objet Chambre */
    private Chambre mapChambre(ResultSet rs) throws SQLException {
        Chambre c = new Chambre();
        c.setId(rs.getInt("id"));
        c.setNumero(rs.getString("numero"));
        c.setType(rs.getString("type"));
        c.setPrix(rs.getDouble("prix"));
        c.setDescription(rs.getString("description"));
        c.setDisponible(rs.getBoolean("disponible"));
        try {
            c.setEtat(rs.getString("etat"));
        } catch (SQLException ex) {
            // colonne etat absente : on déduit depuis disponible
            c.setEtat(rs.getBoolean("disponible") ? "disponible" : "occupee");
        }
        return c;
    }
}