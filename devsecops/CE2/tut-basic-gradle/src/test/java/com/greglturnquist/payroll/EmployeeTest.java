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

    @Test
    void testEmployeeId() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        employee.setId(1L);
        assertEquals(1L, employee.getId());
    }

    @Test
    void testEmployeeEquality() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        Employee e2 = new Employee("Bilbo", "Baggins", "burglar");
        assertEquals(e1.getFirstName(), e2.getFirstName());
        assertEquals(e1.getLastName(), e2.getLastName());
        assertEquals(e1.getDescription(), e2.getDescription());
    }

    @Test
    void testEmployeeNullId() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        assertNull(employee.getId());
    }

    @Test
    void testEmployeeFirstNameUpdate() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        employee.setFirstName("Samwise");
        assertNotEquals("Bilbo", employee.getFirstName());
        assertEquals("Samwise", employee.getFirstName());
    }

    @Test
    void testEmployeeLastNameUpdate() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        employee.setLastName("Gamgee");
        assertNotEquals("Baggins", employee.getLastName());
        assertEquals("Gamgee", employee.getLastName());
    }

    @Test
    void testEmployeeDescriptionUpdate() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        employee.setDescription("gardener");
        assertNotEquals("burglar", employee.getDescription());
        assertEquals("gardener", employee.getDescription());
    }

    @Test
    void testEmployeeEquals() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        Employee e2 = new Employee("Bilbo", "Baggins", "burglar");
        e1.setId(1L);
        e2.setId(1L);
        assertEquals(e1, e2);
    }

    @Test
    void testEmployeeNotEquals() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        Employee e2 = new Employee("Frodo", "Baggins", "thief");
        assertNotEquals(e1, e2);
    }

    @Test
    void testEmployeeEqualsNull() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        assertNotEquals(null, e1);
    }

    @Test
    void testEmployeeEqualsSameObject() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        assertEquals(e1, e1);
    }

    @Test
    void testEmployeeHashCode() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        Employee e2 = new Employee("Bilbo", "Baggins", "burglar");
        e1.setId(1L);
        e2.setId(1L);
        assertEquals(e1.hashCode(), e2.hashCode());
    }

}
