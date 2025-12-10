import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;

public class UDPClient {
    public static void main(String[] args) {
        System.out.println("UDP client sending to localhost:3000");
        try (DatagramSocket ds = new DatagramSocket()) {
            String msg = "Hello Server";
            InetAddress ip = InetAddress.getByName("localhost");
            DatagramPacket dp = new DatagramPacket(msg.getBytes(), msg.length(), ip, 3000);
            ds.send(dp);
            System.out.println("Message sent.");
        } catch (Exception e) {
            System.err.println("UDP client error: " + e.getMessage());
        }
    }
}
