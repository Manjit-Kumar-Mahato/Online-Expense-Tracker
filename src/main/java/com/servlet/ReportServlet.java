package com.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.query.Query;

import com.db.HibernateUtil;

@WebServlet("/reports")
public class ReportServlet extends HttpServlet {

	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		Session session = null;

		try {

			session = HibernateUtil.getSessionFactory().openSession();

			// ================= CATEGORY REPORT =================
			String hqlCategory = "select e.category, sum(e.amount) from Expense e group by e.category";

			Query<Object[]> categoryQuery = session.createQuery(hqlCategory, Object[].class);

			List<Object[]> report = categoryQuery.list();

			req.setAttribute("report", report);

			// ================= MONTHLY REPORT =================
			String hqlMonthly = "select month(e.date), sum(e.amount) from Expense e group by month(e.date) order by month(e.date)";

			Query<Object[]> monthlyQuery = session.createQuery(hqlMonthly, Object[].class);

			List<Object[]> monthly = monthlyQuery.list();

			req.setAttribute("monthly", monthly);

			// ================= FORWARD TO JSP =================
			RequestDispatcher rd = req.getRequestDispatcher("reports.jsp");
			rd.forward(req, resp);

		} catch (Exception e) {

			e.printStackTrace();

		} finally {

			if (session != null) {
				session.close();
			}
		}
	}
}