package com.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

import com.dao.AccidentDAO;
import com.model.Accident;

@WebServlet("/ViewMyReportsController")
public class ViewMyReportsController extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session == null || session.getAttribute("userId") == null){
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        AccidentDAO dao = new AccidentDAO();
        List<Accident> list = dao.getAccidentsByUser(userId);

        request.setAttribute("accidents", list);

        RequestDispatcher rd = request.getRequestDispatcher("view_myreports.jsp");
        rd.forward(request, response);
    }
}