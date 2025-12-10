import java.util.Scanner;

public class LeakyBucket {
    public static void main(String[] args) {
        try (Scanner sc = new Scanner(System.in)) {
            System.out.print("Enter bucket size: ");
            int bucket = sc.nextInt();

            System.out.print("Enter incoming packets: ");
            int packets = sc.nextInt();

            if (packets > bucket) {
                System.out.println("Packets dropped: " + (packets - bucket));
                packets = bucket;
            }

            System.out.println("Sending packets...");
            while (packets > 0) {
                System.out.println("Leaked packet");
                packets--;
                try {
                    Thread.sleep(1000); // small delay to simulate leak rate
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                    System.err.println("Interrupted");
                    break;
                }
            }
            System.out.println("Done.");
        }
    }
}
