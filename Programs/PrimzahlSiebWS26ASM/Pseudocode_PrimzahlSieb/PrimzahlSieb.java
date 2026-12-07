    /**
 * Die Klasse PrimzahlenSieb ist eine Umsetzung Sieb des Eratosthenes.
 * 
 * Die Klasse hat eine Instanzvariable(Array) mit allen Primzahlen bis 1000,
 * dargestellt durch Boolean-Werte um das abstreichen praktisch umzusetzen.
 * Das Array _zahlen wird durchlaufen und in jedem Schritt wird die Funktion
 * deleteVielfache gestartet welche die Vielfachen bis 1000 der derzeitigen Zahl auf false setzt.
 * Am Ende bleiben die Primzahl übrig.
 * 
 * @author Felix Knupper
 * @version 06.12.2026
 */

import java.util.Arrays;

public class PrimzahlSieb
{
    private boolean[] _zahlen = new boolean[1001];
    /**
     * Initalisiert Instanzvariable.
     * 
     * Zu beginnt enthält das Objekt nicht die Primzahlen.
     * 
     * Um alle Primzahlen zu erhalten muss die Funktion sieb() aufgerufen werden.
     */
    public PrimzahlSieb()
    {
        for(int i = 2; i < 1001; i++){
            this._zahlen[i] = true;
        }
    }
    
    public boolean[] getZahlen(){
        return this._zahlen;
    }
    
     /**
     * Setzt die Vielfachen einer Zahl auf false.
     * 
     * Sie bekommt einen index Wert. Der Index startet bei 0. 
     * Das 0te Feld in dem Array Zahlen repräsentiert die 1. 
     * Daraus folgt ein Versatz von i+1.
     * 
     * @param index:integer
     * @return boolean:true
     */
    private boolean deleteVielfache(int z){
        int fact = 2;
        while((z * fact) < 1001){
            int v = z * fact;
            this._zahlen[v] = false;
            fact++;
        }
        return true; // Idee: Rückgabe Anzahl der gestrichenen
    }
    
    /**
     * Diese Funktion sieb() ermittelt alle Primzahlen bis 1000
     */
    public void sieb(){
        this._zahlen[0] = false; // Index 0 = Zahl: 1 nicht gleich Primzahl
        for(int i = 2; i < 1001; i++){
            this.deleteVielfache(i);
        }
    }
    
    
    /**
     * Gibt alle Primzahlen aus bis 1000.
     */
    public void printPrimzahlen(){
        for(int i = 2; i < 1001; i++){
            if(this._zahlen[i] == true){
                System.out.println(i);
            }
        }
    }
    
}