
package com.sms.dao;

import com.sms.model.Student;

public class TestUpdateDelete {

    public static void main(String[] args) {

        StudentDAO dao = new StudentDAO();

        // Update student with ID 4
        Student student = new Student();

        student.setId(4);
        student.setName("Ananya Sharma Updated");
        student.setEmail("ananya@gmail.com");
        student.setPhone("9876543213");
        student.setDepartment("Information Technology");
        student.setCourse("B.Tech");
        student.setSemester(7);

        boolean updated = dao.updateStudent(student);

        if (updated) {
            System.out.println("Student updated successfully!");
        } else {
            System.out.println("Student update failed!");
        }

        // Delete student with ID 4
        boolean deleted = dao.deleteStudent(4);

        if (deleted) {
            System.out.println("Student deleted successfully!");
        } else {
            System.out.println("Student deletion failed!");
        }
    }
}
