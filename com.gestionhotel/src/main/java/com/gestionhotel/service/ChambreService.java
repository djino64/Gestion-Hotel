package com.gestionhotel.service;

import com.gestionhotel.modele.Chambre;

import java.util.ArrayList;
import java.util.List;

public class ChambreService {

    // Liste simulant la base de données
    private static List<Chambre> chambres = new ArrayList<>();
    private static int idCounter = 1;

    // Lister toutes les chambres
    public List<Chambre> getAllChambres() {
        return chambres;
    }

    // Ajouter une nouvelle chambre
    public void ajouterChambre(Chambre chambre) {
        chambre.setIdChambre(idCounter++); // attribuer un ID unique
        chambres.add(chambre);
    }

    // Modifier une chambre existante
    public boolean modifierChambre(Chambre chambre) {
        for (int i = 0; i < chambres.size(); i++) {
            if (chambres.get(i).getIdChambre() == chambre.getIdChambre()) {
                chambres.set(i, chambre);
                return true;
            }
        }
        return false;
    }

    // Supprimer une chambre par ID
    public boolean supprimerChambre(int idChambre) {
        return chambres.removeIf(c -> c.getIdChambre() == idChambre);
    }

    // Récupérer une chambre par ID
    public Chambre getChambreById(int idChambre) {
        for (Chambre c : chambres) {
            if (c.getIdChambre() == idChambre) {
                return c;
            }
        }
        return null; // non trouvée
    }

    // Exemple pour remplir des chambres initiales (facultatif)
    public void initChambres() {
        if (chambres.isEmpty()) {
            ajouterChambre(new Chambre("101", "Simple", 50.0, "DISPONIBLE"));
            ajouterChambre(new Chambre("102", "Double", 80.0, "DISPONIBLE"));
            ajouterChambre(new Chambre("103", "Suite", 120.0, "RESERVEE"));
        }
    }
}