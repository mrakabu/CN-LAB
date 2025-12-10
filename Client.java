import java.io.*;
import java.net.*;

public class Client {
    public static void main(String[] args) {
        System.out.println("Client starting...");
        try (Socket s = new Socket("localhost", 4000);
             BufferedReader kb = new BufferedReader(new InputStreamReader(System.in));
             PrintWriter out = new PrintWriter(s.getOutputStream(), true);
             BufferedReader in = new BufferedReader(new InputStreamReader(s.getInputStream()))) {

            System.out.print("Enter file name: ");
            String fname = kb.readLine();
            out.println(fname);

            String line;
            while ((line = in.readLine()) != null) {
                System.out.println(line);
            }
        } catch (IOException e) {
            System.err.println("I/O error: " + e.getMessage());
        }
    }
}
