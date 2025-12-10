import java.util.Arrays;
import java.util.Scanner;

public class CRC {
    public static void main(String[] args) {
        try (Scanner scan = new Scanner(System.in)) {
            System.out.print("Enter size of data: ");
            int n = scan.nextInt();
            int data[] = new int[n];
            System.out.println("Enter data bits:");
            for (int i = 0; i < n; i++) data[i] = scan.nextInt();

            System.out.print("Enter size of divisor: ");
            int m = scan.nextInt();
            int divisor[] = new int[m];
            System.out.println("Enter divisor bits:");
            for (int i = 0; i < m; i++) divisor[i] = scan.nextInt();

            int[] remainder = divide(data, divisor);
            System.out.print("Data + CRC: ");
            for (int i = 0; i < data.length; i++) System.out.print(data[i]);
            for (int i = 0; i < remainder.length; i++) System.out.print(remainder[i]);
            System.out.println();
        }
    }

    static int[] divide(int data[], int divisor[]) {
        int[] rem = Arrays.copyOf(data, data.length + divisor.length - 1);
        for (int i = 0; i < data.length; i++) {
            if (rem[i] == 1) {
                for (int j = 0; j < divisor.length; j++) {
                    rem[i + j] ^= divisor[j];
                }
            }
        }
        return Arrays.copyOfRange(rem, rem.length - (divisor.length - 1), rem.length);
    }
}
