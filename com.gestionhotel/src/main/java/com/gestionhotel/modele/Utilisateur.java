package com.gestionhotel.modele;

public class Utilisateur {
    private int id;
    private String nom;
    private String email;
    private String motDePasse;
    private String role; // "admin" ou "utilisateur"

    public Utilisateur() {
    	
    }

    public Utilisateur(String nom, String email, String motDePasse, String role) {
        this.nom = nom;
        this.email = email;
        this.motDePasse = motDePasse;
        this.role = role;
    }

    // CORRECTION : getId() est le nom correct
    public int getId() { 
    	return id;
    }
    
    public void setId(int id) { 
    	this.id = id;
    }

    // CORRECTION : alias pour compatibilité avec les JSP
    public int getIdUtilisateur() { 
    	return id;
    }

    public String getNom() {
    	return nom;
    }
    
    public void setNom(String nom) { 
    	this.nom = nom;
    }

    public String getEmail() {
    	return email;
    }
    
    public void setEmail(String email) { 
    	this.email = email; 
    }

    public String getMotDePasse() {
    	return motDePasse; 
    }
    
    
    public void setMotDePasse(String motDePasse) {
    	this.motDePasse = motDePasse; 
    }

    public String getRole() {
    	return role; 
    }
    
    public void setRole(String role) {
    	this.role = role;
    }
}