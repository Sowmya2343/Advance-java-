package com.gqt;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

@WebServlet("/SaveRecord")
public class SaveRecord extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        int sid = Integer.parseInt(request.getParameter("sid"));
        String name = request.getParameter("fn");
        String gender = request.getParameter("gender");
        String city = request.getParameter("city");
        String course = request.getParameter("course");
        float amount = Float.parseFloat(request.getParameter("amount"));

        // Hibernate setup
        SessionFactory sf = new Configuration().configure().buildSessionFactory();
        Session session = sf.openSession();
        Transaction t = session.beginTransaction();

        // 🔥 Check if student already exists
        Student existing = session.get(Student.class, sid);

        if (existing == null) {
            // Create new object
            Student s = new Student();
            s.setSid(sid);
            s.setSname(name);
            s.setGender(gender);
            s.setCity(city);
            s.setCourse(course);
            s.setAmount(amount);

            session.save(s);
            System.out.println("New student saved");
        } else {
            System.out.println("ID already exists!");
        }

        t.commit();
        session.close();

        // Redirect
        response.sendRedirect("/miniproject/Save.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}