package com.servlet;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.query.Query;

import com.db.HibernateUtil;
import com.entity.Expense;
import com.entity.User;

@WebServlet("/viewExpenses")
public class ViewExpenseServlet extends HttpServlet {

	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {

		HttpSession sessionUser = req.getSession();
		User user = (User) sessionUser.getAttribute("loginUser");

		if (user == null) {
			resp.sendRedirect("login.jsp");
			return;
		}

		String title = req.getParameter("title");
		String category = req.getParameter("category");
		String date = req.getParameter("date");

		Session session = HibernateUtil.getSessionFactory().openSession();

		String hql = "from Expense e where e.user.id=:uid";

		if (title != null && !title.isEmpty()) {
			hql += " and e.title like :title";
		}

		if (category != null && !category.isEmpty()) {
			hql += " and e.category=:category";
		}

		if (date != null && !date.isEmpty()) {
			hql += " and e.date=:date";
		}

		hql += " order by e.date desc";

		Query<Expense> q = session.createQuery(hql, Expense.class);

		q.setParameter("uid", user.getId());

		if (title != null && !title.isEmpty()) {
			q.setParameter("title", "%" + title + "%");
		}

		if (category != null && !category.isEmpty()) {
			q.setParameter("category", category);
		}

		if (date != null && !date.isEmpty()) {
			q.setParameter("date", Date.valueOf(date));
		}

		List<Expense> list = q.list();

		req.setAttribute("expenses", list);

		RequestDispatcher rd = req.getRequestDispatcher("/view_expenses.jsp");
		rd.forward(req, resp);

		session.close();
	}
}