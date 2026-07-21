package com.greglturnquist.payroll;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class HomeControllerTest {

    @Test
    void testIndexReturnsCorrectView() {
        HomeController controller = new HomeController();
        String result = controller.index();
        assertEquals("index", result);
    }
}
