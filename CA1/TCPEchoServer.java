import java.io.*;
import java.net.*;
 
/**
 * A simple TCP/IP server that sends back lines as they are typed
 * The server port must be passed as a command-line argument
 * 
 * @author lmn@isep.ipp.pt
 */
public class TCPEchoServer {
 
    private ServerSocket serverSocket;

    /**
     * Starts the EchoServer, bindind it to the specified port
     * 
     * @param port The port binded to the server at localhost
     */
    public TCPEchoServer(int port){
        serverSocket = null;

        try{
            serverSocket = new ServerSocket(port);
            System.out.println("Server listening on port: " + port); 
 
        } catch (IOException e) {
            System.err.println("Server exception: " + e.getMessage());
            e.printStackTrace();
        }
    }

    /**
     * Waits for a client connection and sends back lines as they are typed
     */
    public void waitConnections(){
        Socket clientSocket = null;

        while(true){
            try {
                clientSocket = serverSocket.accept();
    
                System.out.println("Connected to " + clientSocket.getInetAddress().getHostAddress() + ":" + clientSocket.getPort());
                
                BufferedReader in = new BufferedReader(new InputStreamReader(clientSocket.getInputStream()));
                PrintWriter out = new PrintWriter(clientSocket.getOutputStream(), true);
                
                String inputLine;
                while ((inputLine = in.readLine()) != null) {

                    System.out.println("server received " + inputLine.length() + " bytes");

                    // String Reversal
                    String reversedInputLine = stringReversal(inputLine);

                    // String invert capitalization
                    String stringInvertedCapitalization = invertCase(reversedInputLine);

                    // Counting lower case characters
                    int lowerCaseCount = numberOfLowerCaseChars(stringInvertedCapitalization);

                    // Output

                    out.println(stringInvertedCapitalization);
                    out.println("[" + lowerCaseCount + " lowercase characters]");
                    //out.println(lowerCaseCount);
                    //
                    //for (int i = 0; i < lowerCaseCount; i++) {
                    //
                    //    out.println("DevOps is cool!");
                    //
                    //}


                }
    
                System.out.println("Client exiting...");
                in.close();
                out.close();
                clientSocket.close();
            } catch (IOException e) {
                System.err.println("Server exception: " + e.getMessage());
                e.printStackTrace();
            }
        }  
    }


    /**
     * Creates a TCP server and waits for client connections
     * @param args The server's port should be passed here
    **/
    public static void main(String[] args) {
        if (args.length < 1){
            System.err.println("Usage: java EchoServer <port number>");
            System.exit(1);
        } 
 
        int port = Integer.parseInt(args[0]);
 
        TCPEchoServer echoServer = new TCPEchoServer(port);

        echoServer.waitConnections();
    }

    /**
     * Takes a String and reverts its order
     * @param the String that we want to be reversed
     **/
    public static String stringReversal (String word) {

        String reversedWord = "";

        for (int i = word.length() - 1; i >= 0; i--) {

            reversedWord += word.charAt(i);

        }

        return reversedWord;

    }

    /**
     * Takes a String and reverts its capitalization
     * @param the String that we want its capitalization to be reversed
     **/
   public static String invertCase(String word){

       String invertCase = "";

       for (int i = 0; i < word.length(); i++){

         if (Character.isLowerCase(word.charAt(i))) {

             invertCase += Character.toUpperCase(word.charAt(i));

         } else {

             invertCase += Character.toLowerCase(word.charAt(i));

         }

       }

       return invertCase;
   }

    /**
     * Takes a String, reverts its capitalization and then counts its lowercase characters
     * @param the String that we want its capitalization to be reversed
     **/
   public static int numberOfLowerCaseChars (String word) {

       int counter = 0;

       for (int i = 0; i < word.length(); i++) {

           if (Character.isLowerCase(word.charAt(i))) {

               counter++;

           }

       }

       return counter;

    }

}