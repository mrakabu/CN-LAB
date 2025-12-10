import java.math.BigInteger;
import java.util.Scanner;

public class RSA {
    public static void main(String[] args) {
        try (Scanner sc = new Scanner(System.in)) {
            System.out.print("Enter message: ");
            String msg = sc.nextLine();

            // small primes for demonstration only. For real use, use secure large primes.
            BigInteger p = new BigInteger("61");
            BigInteger q = new BigInteger("53");
            BigInteger n = p.multiply(q);
            BigInteger phi = p.subtract(BigInteger.ONE).multiply(q.subtract(BigInteger.ONE));
            BigInteger e = new BigInteger("17"); // choose e coprime to phi
            BigInteger d = e.modInverse(phi);

            BigInteger m = new BigInteger(msg.getBytes());
            BigInteger c = m.modPow(e, n);
            BigInteger dmsg = c.modPow(d, n);

            System.out.println("Encrypted (numeric): " + c);
            System.out.println("Decrypted: " + new String(dmsg.toByteArray()));
        }
    }
}
