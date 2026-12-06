import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * Die Test-Klasse PrimzahlSiebTest.
 *
 * @author  Felix Knupper
 * @version 06.12.2026
 */
public class PrimzahlSiebTest
{
    @Test
    public void testPrimzahlen(){
        PrimzahlSieb pz;
        boolean[] primzahlen;
        
        pz = new PrimzahlSieb();
        primzahlen = pz.getZahlen();
        
        pz.sieb();
        
        for( int i = 1; i <= primzahlen.length; i++ ){
            if(primzahlen[i-1]){
                int zahl = i; // i = Zahl durch primzahlen.length
                
                // n ist prim, wenn es keinen Teiler zwischen 2 und n−1 gibt.
                for(int u = 2; u < zahl; u++ ){ // n-1 durc <
                        assertFalse(zahl % u == 0);
                }
            }

        }
    }
}