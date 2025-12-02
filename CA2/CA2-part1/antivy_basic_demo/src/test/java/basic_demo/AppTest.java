package basic_demo;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class AppTest {

    @Test
    void testSoma() {
        int a = 20;
        int b = 20;
        int c = a + b;

        assertEquals(40, c);
    }
}