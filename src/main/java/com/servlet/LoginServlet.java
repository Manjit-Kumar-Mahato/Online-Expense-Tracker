package com.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.query.Query;

import com.db.HibernateUtil;
import com.entity.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
		resp.sendRedirect(req.getContextPath() + "/login.jsp");
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String email = req.getParameter("email");
		String password = req.getParameter("password");

		HttpSession sessionMsg = req.getSession();

		try {

			Session session = HibernateUtil.getSessionFactory().openSession();

			Query<User> q = session.createQuery("from User where email=:em and password=:ps", User.class);

			q.setParameter("em", email);
			q.setParameter("ps", password);

			User user = q.uniqueResult();

			if (user != null) {

				sessionMsg.setAttribute("loginUser", user);

				resp.sendRedirect(req.getContextPath() + "/dashboard.jsp");

			} else {

				sessionMsg.setAttribute("errorMsg", "Invalid Email or Password");
				resp.sendRedirect("login.jsp");
			}

			session.close();

		} catch (Exception e) {
			e.printStackTrace();
			resp.setContentType("text/plain");
			resp.getWriter().println(e.getMessage());
		}
	}
}