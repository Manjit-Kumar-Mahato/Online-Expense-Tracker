package com.servlet;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.db.HibernateUtil;
import com.entity.Expense;

@WebServlet("/deleteExpense")
public class DeleteExpenseServlet extends HttpServlet {

	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {

		try {

			int id = Integer.parseInt(req.getParameter("id"));

			Session session = HibernateUtil.getSessionFactory().openSession();
			Transaction tx = session.beginTransaction();

			Expense expense = session.get(Expense.class, id);

			if (expense != null) {
				session.delete(expense);
			}

			tx.commit();
			session.close();

			resp.sendRedirect("viewExpenses");

		} catch (Exception e) {

			e.printStackTrace();
		}
	}
}