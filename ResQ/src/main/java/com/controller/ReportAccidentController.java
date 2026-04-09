package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;

import com.dao.AccidentDAO;
import com.model.Accident;

@MultipartConfig
@WebServlet("/ReportAccidentController")
public class ReportAccidentController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        String state = request.getParameter("state");
        String districtAP = request.getParameter("districtAP");
        String districtTS = request.getParameter("districtTS");

        String district = (districtAP != null && !districtAP.isEmpty())
                            ? districtAP
                            : districtTS;

        String description = request.getParameter("description");

        HttpSession session = request.getSession(false);

        if(session == null || session.getAttribute("userId") == null){

            System.out.println("Session missing! Redirecting to login...");
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        Part filePart = request.getPart("photo");
        String fileName = filePart.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") + "uploads";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        if (fileName != null && !fileName.isEmpty()) {
            filePart.write(uploadPath + File.separator + fileName);
        }

        String location = state + ", " + district;

        Accident accident = new Accident();

        accident.setReportedby(userId);   
        accident.setLocation(location);
        accident.setDescription(description);
        accident.setStatus("REPORTED");
        accident.setPhoto(fileName);

        System.out.println("UserId: " + userId);
        System.out.println("Location: " + location);
        System.out.println("Description: " + description);
        System.out.println("Photo: " + fileName);

        AccidentDAO dao = new AccidentDAO();
        boolean result = dao.reportAccident(accident);

        System.out.println("Insert status: " + result);

        response.sendRedirect("public_dashboard.jsp");
    }
}