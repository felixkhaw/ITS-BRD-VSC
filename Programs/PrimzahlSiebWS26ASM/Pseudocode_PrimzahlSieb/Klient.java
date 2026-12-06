
/**
 * Dient als Puppenspieler
 * 
 * @author Felix Knupper 
 * @version 06.12.2026
 */
public class Klient
{
    /**
     * Ist der Einstiegspunkt und baut das PrimzahlSieb Objekt bzw. 
     * führt die Funktionen sieb() und printPrimzahlen() auf ihm aus.
     */
    public void run()
    {
        PrimzahlSieb pz = new PrimzahlSieb();
        pz.sieb();
        pz.printPrimzahlen();
    }
}