package com.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.entity.User;
import com.db.HibernateUtil;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String confirm = req.getParameter("confirm_password");

		HttpSession sessionMsg = req.getSession();

		if (!password.equals(confirm)) {
			sessionMsg.setAttribute("errorMsg", "Password does not match");
			resp.sendRedirect("register.jsp");
			return;
		}

		try {

			Session session = HibernateUtil.getSessionFactory().openSession();
			Transaction tx = session.beginTransaction();

			User user = new User();
			user.setName(name);
			user.setEmail(email);
			user.setPassword(password);

			session.save(user);

			tx.commit();
			session.close();

			sessionMsg.setAttribute("successMsg", "Registration Successful");
			resp.sendRedirect("login.jsp");

		} catch (Exception e) {
			e.printStackTrace();
			resp.getWriter().println("Error: " + e.getMessage());
		}
	}
}