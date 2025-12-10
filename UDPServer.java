import java.net.DatagramPacket;
import java.net.DatagramSocket;

public class UDPServer {
    public static void main(String[] args) {
        System.out.println("UDP server listening on port 3000...");
        try (DatagramSocket ds = new DatagramSocket(3000)) {
            byte[] buf = new byte[1024];
            DatagramPacket dp = new DatagramPacket(buf, buf.length);
            ds.receive(dp);
            String received = new String(dp.getData(), 0, dp.getLength());
            System.out.println("Client says: " + received);
        } catch (Exception e) {
            System.err.println("UDP server error: " + e.getMessage());
        }
    }
}
