package com.gestionhotel.modele;

import java.time.LocalDate;

public class Reservation {

    private int idReservation;
    private int idUtilisateur;
    private int idChambre;
    private LocalDate dateDebut;
    private LocalDate dateFin;
    private String etat;

    // ==================== CONSTRUCTEURS ====================

    // Constructeur par défaut (obligatoire pour le mapping dans le DAO)
    public Reservation() {
    }

    // Constructeur avec paramètres (déjà existant)
    public Reservation(int idChambre, int idUtilisateur, LocalDate dateDebut, LocalDate dateFin, String etat) {
        this.idChambre = idChambre;
        this.idUtilisateur = idUtilisateur;
        this.dateDebut = dateDebut;
        this.dateFin = dateFin;
        this.etat = etat;
    }

    // ==================== GETTERS & SETTERS ====================

    public int getIdReservation() {
        return idReservation;
    }

    public void setIdReservation(int idReservation) {
        this.idReservation = idReservation;
    }

    public int getIdUtilisateur() {
        return idUtilisateur;
    }

    public void setIdUtilisateur(int idUtilisateur) {
        this.idUtilisateur = idUtilisateur;
    }

    public int getIdChambre() {
        return idChambre;
    }

    public void setIdChambre(int idChambre) {
        this.idChambre = idChambre;
    }

    public LocalDate getDateDebut() {
        return dateDebut;
    }

    public void setDateDebut(LocalDate dateDebut) {
        this.dateDebut = dateDebut;
    }

    public LocalDate getDateFin() {
        return dateFin;
    }

    public void setDateFin(LocalDate dateFin) {
        this.dateFin = dateFin;
    }

    public String getEtat() {
        return etat;
    }

    public void setEtat(String etat) {
        this.etat = etat;
    }
}