
package com.sms.dao;

import java.util.List;

import com.sms.model.Student;

public class TestStudentDAO {

    public static void main(String[] args) {

        StudentDAO dao = new StudentDAO();

        Student student = new Student();

        student.setName("Ananya Sharma");
        student.setEmail("ananya@gmail.com");
        student.setPhone("9876543213");
        student.setDepartment("Information Technology");
        student.setCourse("B.Tech");
        student.setSemester(6);

        boolean inserted = dao.addStudent(student);

        if (inserted) {
            System.out.println("Student added successfully!");
        } else {
            System.out.println("Student insertion failed!");
        }

        System.out.println("\nStudent Records:");

        List<Student> students = dao.getAllStudents();

        for (Student s : students) {
            System.out.println(
                s.getId() + " | " +
                s.getName() + " | " +
                s.getEmail() + " | " +
                s.getDepartment() + " | " +
                s.getSemester()
            );
        }
    }
}
