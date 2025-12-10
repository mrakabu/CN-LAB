import java.util.Scanner;

public class BellmanFord {
    static final int INF = 999;

    public static void main(String[] args) {
        try (Scanner sc = new Scanner(System.in)) {
            System.out.print("Enter number of vertices: ");
            int V = sc.nextInt();

            int graph[][] = new int[V][V];
            System.out.println("Enter adjacency matrix:");
            for (int i = 0; i < V; i++)
                for (int j = 0; j < V; j++)
                    graph[i][j] = sc.nextInt();

            System.out.print("Enter source vertex (0-based): ");
            int src = sc.nextInt();

            int dist[] = new int[V];
            for (int i = 0; i < V; i++)
                dist[i] = INF;
            dist[src] = 0;

            for (int i = 0; i < V - 1; i++)
                for (int u = 0; u < V; u++)
                    for (int v = 0; v < V; v++)
                        if (graph[u][v] != 0 && dist[u] + graph[u][v] < dist[v])
                            dist[v] = dist[u] + graph[u][v];

            System.out.println("Shortest distances from " + src + ":");
            for (int i = 0; i < V; i++)
                System.out.println(src + " -> " + i + " = " + dist[i]);
        } // Scanner closed automatically
    }
}
