package com.gestionhotel.service;

import com.gestionhotel.modele.Reservation;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class ReservationService {

    private static List<Reservation> reservations = new ArrayList<>();
    private static int idCounter = 1;

    public List<Reservation> getAllReservations() {
        return reservations;
    }

    public List<Reservation> getReservationsByUser(int idUtilisateur) {
        List<Reservation> list = new ArrayList<>();
        for (Reservation r : reservations) {
            if (r.getIdUtilisateur() == idUtilisateur) {
                list.add(r);
            }
        }
        return list;
    }

    public void ajouterReservation(Reservation reservation) {
        reservation.setIdReservation(idCounter++);
        reservations.add(reservation);
    }

    public boolean annulerReservation(int idReservation) {
        for (Reservation r : reservations) {
            if (r.getIdReservation() == idReservation && r.getEtat().equals("CONFIRMEE")) {
                r.setEtat("ANNULEE");
                return true;
            }
        }
        return false;
    }

    public void initReservations() {
        if (reservations.isEmpty()) {
            ajouterReservation(new Reservation(101, 2, LocalDate.now(), LocalDate.now().plusDays(2), "CONFIRMEE"));
            ajouterReservation(new Reservation(102, 2, LocalDate.now(), LocalDate.now().plusDays(3), "CONFIRMEE"));
        }
    }
}