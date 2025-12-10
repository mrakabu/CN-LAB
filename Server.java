import java.io.*;
import java.net.*;

public class Server {
    public static void main(String[] args) {
        System.out.println("Server starting...");
        try (ServerSocket ss = new ServerSocket(4000)) {
            while (true) {
                try (Socket s = ss.accept();
                     BufferedReader in = new BufferedReader(new InputStreamReader(s.getInputStream()));
                     PrintWriter out = new PrintWriter(s.getOutputStream(), true)) {

                    System.out.println("Connection accepted: " + s.getRemoteSocketAddress());
                    String filename = in.readLine();
                    if (filename == null) continue;

                    File file = new File(filename);
                    if (!file.exists()) {
                        out.println("File not found");
                        continue;
                    }
                    try (BufferedReader fr = new BufferedReader(new FileReader(file))) {
                        String str;
                        while ((str = fr.readLine()) != null) {
                            out.println(str);
                        }
                    }
                } catch (IOException e) {
                    System.err.println("Connection error: " + e.getMessage());
                }
                // loop to accept next client
            }
        } catch (IOException e) {
            System.err.println("Server socket error: " + e.getMessage());
        }
    }
}
