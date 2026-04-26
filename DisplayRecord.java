package com.gqt;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

@WebServlet("/DisplayRecord")
public class DisplayRecord extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Create SessionFactory
        SessionFactory sf = new Configuration().configure().buildSessionFactory();

        // Open session
        Session session = sf.openSession();

        // HQL Query
        Query q = session.createQuery("from Student");

        List resultList = q.getResultList();

        // Store data in HttpSession
        HttpSession hs = request.getSession();
        hs.setAttribute("Student", resultList);

        // Close session
        session.close();
        sf.close();

        // Redirect to JSP page
        response.sendRedirect("/miniproject/disp.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}

