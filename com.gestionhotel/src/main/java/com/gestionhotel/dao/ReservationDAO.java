package com.gestionhotel.dao;

import com.gestionhotel.modele.Reservation;
//import com.gestionhotel.util.DBConnexion;
import com.gestionhotel.util.*;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/**
 * ReservationDAO.java
 * EMPLACEMENT : src/main/java/com/gestionhotel/dao/ReservationDAO.java
 */
public class ReservationDAO {

    /** Crée une nouvelle réservation */
    public boolean ajouter(Reservation r) {
        String sql = "INSERT INTO reservations (id_utilisateur, id_chambre, date_debut, date_fin, etat) VALUES (?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, r.getIdUtilisateur());
            ps.setInt(2, r.getIdChambre());
            ps.setDate(3, Date.valueOf(r.getDateDebut()));
            ps.setDate(4, Date.valueOf(r.getDateFin()));
            ps.setString(5, "CONFIRMEE");
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Erreur ajout réservation : " + e.getMessage());
        }
        return false;
    }

    /** Alias utilisé par ReservationServlet (action=reserver) */
    public boolean creer(Reservation r) {
        return ajouter(r);
    }

    /** Liste les réservations d'un utilisateur */
    public List<Reservation> listerParUtilisateur(int idUtilisateur) {
        List<Reservation> liste = new ArrayList<>();
        String sql = "SELECT * FROM reservations WHERE id_utilisateur = ? ORDER BY date_creation DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUtilisateur);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) liste.add(mapReservation(rs));
        } catch (SQLException e) {
            System.err.println("Erreur liste réservations utilisateur : " + e.getMessage());
        }
        return liste;
    }

    /** Liste toutes les réservations (admin) */
    public List<Reservation> listerToutes() {
        List<Reservation> liste = new ArrayList<>();
        String sql = "SELECT * FROM reservations ORDER BY date_creation DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) liste.add(mapReservation(rs));
        } catch (SQLException e) {
            System.err.println("Erreur liste toutes réservations : " + e.getMessage());
        }
        return liste;
    }

    /** Trouve une réservation par son id */
    public Reservation trouverParId(int id) {
        String sql = "SELECT * FROM reservations WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapReservation(rs);
        } catch (SQLException e) {
            System.err.println("Erreur trouver réservation : " + e.getMessage());
        }
        return null;
    }

    /** Annule une réservation (etat = ANNULEE) */
    public boolean annuler(int id) {
        return changerEtat(id, "ANNULEE");
    }

    /** Confirme une réservation (etat = CONFIRMEE) */
    public boolean confirmer(int id) {
        return changerEtat(id, "CONFIRMEE");
    }

    /** Termine une réservation (etat = TERMINEE) */
    public boolean terminer(int id) {
        return changerEtat(id, "TERMINEE");
    }

    /** Change l'état d'une réservation */
    private boolean changerEtat(int id, String etat) {
        String sql = "UPDATE reservations SET etat = ? WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, etat);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Erreur changement état réservation : " + e.getMessage());
        }
        return false;
    }

    /**
     * Vérifie si une chambre est disponible pour une période donnée.
     * Utilisé par ReservationServlet (isChambreDisponible)
     */
    public boolean isChambreDisponible(int idChambre, LocalDate dateDebut, LocalDate dateFin) {
        String sql = "SELECT COUNT(*) FROM reservations " +
                     "WHERE id_chambre = ? AND etat = 'CONFIRMEE' " +
                     "AND NOT (date_fin <= ? OR date_debut >= ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idChambre);
            ps.setDate(2, Date.valueOf(dateDebut));
            ps.setDate(3, Date.valueOf(dateFin));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1) == 0;
        } catch (SQLException e) {
            System.err.println("Erreur vérification disponibilité : " + e.getMessage());
        }
        return false;
    }

    /** Alias pour compatibilité avec l'ancien DAO */
    public boolean estDisponible(int idChambre, String dateDebut, String dateFin) {
        return isChambreDisponible(idChambre,
                LocalDate.parse(dateDebut),
                LocalDate.parse(dateFin));
    }

    /**
     * Calcule le montant total d'une réservation.
     * Utilisé par ReservationServlet (calculerMontantTotal)
     */
    public double calculerMontantTotal(int idChambre, LocalDate dateDebut, LocalDate dateFin) {
        String sql = "SELECT prix FROM chambres WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idChambre);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                double prixNuit = rs.getDouble("prix");
                long nbNuits = dateFin.toEpochDay() - dateDebut.toEpochDay();
                return prixNuit * nbNuits;
            }
        } catch (SQLException e) {
            System.err.println("Erreur calcul montant : " + e.getMessage());
        }
        return 0.0;
    }

    /** Compte les réservations actives (CONFIRMEE) */
    public int compterActives() {
        String sql = "SELECT COUNT(*) FROM reservations WHERE etat = 'CONFIRMEE'";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("Erreur comptage réservations : " + e.getMessage());
        }
        return 0;
    }

    /** Mapping ResultSet → objet Reservation */
    private Reservation mapReservation(ResultSet rs) throws SQLException {
        Reservation r = new Reservation();
        r.setIdReservation(rs.getInt("id"));
        r.setIdUtilisateur(rs.getInt("id_utilisateur"));
        
        r.setIdChambre(rs.getInt("id_chambre"));
        r.setDateDebut(rs.getDate("date_debut").toLocalDate());
        r.setDateFin(rs.getDate("date_fin").toLocalDate());
        r.setEtat(rs.getString("etat"));
        return r;
    }
}