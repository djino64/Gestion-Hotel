package com.gestionhotel.modele;

/**
 * Chambre.java
 * EMPLACEMENT : src/main/java/com/gestionhotel/modele/Chambre.java
 */
public class Chambre {

    private int     id;
    private String  numero;
    private String  type;
    private double  prix;
    private String  etat;        // 'disponible' | 'occupee' | 'reservee'
    private String  description;
    private boolean disponible;

    // ── Constructeur vide ──
    public Chambre() {}

    // ── Constructeur utilisé par GestionChambreServlet (action=ajouter) ──
    // new Chambre(numero, type, prix, etat)
    public Chambre(String numero, String type, double prix, String etat) {
        this.numero     = numero;
        this.type       = type;
        this.prix       = prix;
        this.etat       = etat;
        this.disponible = "disponible".equalsIgnoreCase(etat);
    }

    // ── Constructeur utilisé par GestionChambreServlet (action=modifier) ──
    // new Chambre(id, numero, type, prix, etat)
    public Chambre(int id, String numero, String type, double prix, String etat) {
        this.id         = id;
        this.numero     = numero;
        this.type       = type;
        this.prix       = prix;
        this.etat       = etat;
        this.disponible = "disponible".equalsIgnoreCase(etat);
    }

    // ── Constructeur complet ──
    public Chambre(int id, String numero, String type, double prix,
                   String etat, String description, boolean disponible) {
        this.id          = id;
        this.numero      = numero;
        this.type        = type;
        this.prix        = prix;
        this.etat        = etat;
        this.description = description;
        this.disponible  = disponible;
    }

    // ── Getters & Setters ──

    public int getId()                   { return id; }
    public void setId(int id)            { this.id = id; }

    public String getNumero()            { return numero; }
    public void setNumero(String numero) { this.numero = numero; }

    public String getType()              { return type; }
    public void setType(String type)     { this.type = type; }

    public double getPrix()              { return prix; }
    public void setPrix(double prix)     { this.prix = prix; }

    public String getEtat()              { return etat; }
    public void setEtat(String etat) {
        this.etat = etat;
        this.disponible = "disponible".equalsIgnoreCase(etat);
    }

    public String getDescription()               { return description; }
    public void setDescription(String description) { this.description = description; }

    public boolean isDisponible()                { return disponible; }
    public void setDisponible(boolean disponible) {
        this.disponible = disponible;
        if (this.etat == null) {
            this.etat = disponible ? "disponible" : "occupee";
        }
    }

    @Override
    public String toString() {
        return "Chambre{id=" + id + ", numero='" + numero + "', type='" + type +
               "', prix=" + prix + ", etat='" + etat + "'}";
    }
}