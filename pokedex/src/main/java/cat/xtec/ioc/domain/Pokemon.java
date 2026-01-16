/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package cat.xtec.ioc.domain;

/**
 *
 * @author joel
 */

public class Pokemon {

    private String id;
    private String nom;
    private String generacio;
    private String descripcio;
    private String tipus;

    public Pokemon(){
        
    }
    
    public Pokemon(String id, String nom, String generacio, String descripcio, String tipus) {
        this.id = id;
        this.nom = nom;
        this.generacio = generacio;
        this.descripcio = descripcio;
        this.tipus = tipus;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }
    
    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getGeneracio() {
        return generacio;
    }

    public void setGeneracio(String generacio) {
        this.generacio = generacio;
    }

    public String getDescripcio() {
        return descripcio;
    }

    public void setDescripcio(String descripcio) {
        this.descripcio = descripcio;
    }

    public String getTipus() {
        return tipus;
    }

    public void setTipus(String tipus) {
        this.tipus = tipus;
    }


}