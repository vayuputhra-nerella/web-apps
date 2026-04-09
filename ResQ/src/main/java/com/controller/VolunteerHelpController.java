package com.controller;

import java.io.IOException;

import com.dao.VolunteerDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/VolunteerHelpController")
public class VolunteerHelpController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        int accidentId = Integer.parseInt(request.getParameter("id"));

        HttpSession session = request.getSession(false);

        if(session == null || session.getAttribute("userId") == null){
            response.sendRedirect("login.jsp");
            return;
        }

        int reportedby = (Integer) session.getAttribute("userId");
        

        VolunteerDAO dao = new VolunteerDAO();

        boolean flag = dao.assignVolunteer(accidentId, reportedby);

        System.out.println("ReportedBy : " + reportedby);
        System.out.println("Accident ID: " + accidentId);
        System.out.println("Update result: " + flag);

        response.sendRedirect("ViewVolunteerAlertsController");
    }
}
