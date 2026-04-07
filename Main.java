import java.io.FileReader;

public class Main {
    public static void main(String[] args) throws Exception {
        FileReader reader = new FileReader("entrada.txt");
        Scanner scanner = new Scanner(reader);
        scanner.yylex();
    }
}