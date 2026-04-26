package com.gqt;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

@WebServlet("/GetStudentById")
public class GetStudentById extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get student ID from request
        int sid = Integer.parseInt(request.getParameter("sid"));

        // 2. Hibernate setup
        SessionFactory sf = new Configuration().configure().buildSessionFactory();
        Session session = sf.openSession();

        // 3. Fetch student from database
        Student s = session.get(Student.class, sid);

        // 4. Close session
        session.close();

        // 5. Send student object to JSP
        request.setAttribute("student", s);

        // 6. Forward to JSP page
        request.getRequestDispatcher("updateStudent.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}