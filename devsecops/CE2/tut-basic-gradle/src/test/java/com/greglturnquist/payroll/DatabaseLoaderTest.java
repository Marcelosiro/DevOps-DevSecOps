package com.greglturnquist.payroll;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;
import org.mockito.Mock;

public class DatabaseLoaderTest {

    @Test
    void testDatabaseLoaderInstantiation() {
        EmployeeRepository mockRepo = mock(EmployeeRepository.class);
        DatabaseLoader loader = new DatabaseLoader(mockRepo);
        assertNotNull(loader);
    }
}
