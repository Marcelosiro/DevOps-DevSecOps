package com.greglturnquist.payroll;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class EmployeeTest {

    @Test
    void testEmployeeConstructor() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        assertEquals("Bilbo", employee.getFirstName());
        assertEquals("Baggins", employee.getLastName());
        assertEquals("burglar", employee.getDescription());
    }

    @Test
    void testEmployeeSetters() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        employee.setFirstName("Frodo");
        employee.setLastName("Baggins");
        employee.setDescription("thief");
        assertEquals("Frodo", employee.getFirstName());
        assertEquals("Baggins", employee.getLastName());
        assertEquals("thief", employee.getDescription());
    }

    @Test
    void testEmployeeToString() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        String result = employee.toString();
        assertNotNull(result);
        assertTrue(result.contains("Bilbo"));
        assertTrue(result.contains("Baggins"));
    }
}
