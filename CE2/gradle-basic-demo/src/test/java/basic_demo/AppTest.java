package basic_demo;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class AppTest {
    @Test
    void getGreeting_shouldReturnExpectedMessage() {
        App app = new App();
        assertEquals("\nWelcome to \"Multi-User Chat Application\"!\n", app.getGreeting());
    }
}
