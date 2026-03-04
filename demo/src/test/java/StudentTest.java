

import org.junit.Test;
import org.junit.jupiter.api.DisplayName;

import com.example.Student;

import static org.junit.Assert.assertEquals;

public class StudentTest {
    


    @Test   
    public void StudentTestMethod() {
       Student student = new Student("c123", "John", "12345", "password123", null);
       assertEquals("John", student.getGivenNames());
        
    }

}   
