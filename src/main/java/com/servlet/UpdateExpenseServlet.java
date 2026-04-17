package com.servlet;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.db.HibernateUtil;
import com.entity.Expense;

@WebServlet("/updateExpense")
public class UpdateExpenseServlet extends HttpServlet {

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {

		try {

			int id = Integer.parseInt(req.getParameter("id"));
			String title = req.getParameter("title");
			String category = req.getParameter("category");
			double amount = Double.parseDouble(req.getParameter("amount"));
			String description = req.getParameter("description");
			String dateStr = req.getParameter("date");

			Date date = new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);

			Session session = HibernateUtil.getSessionFactory().openSession();
			Transaction tx = session.beginTransaction();

			Expense expense = session.get(Expense.class, id);

			expense.setTitle(title);
			expense.setCategory(category);
			expense.setAmount(amount);
			expense.setDescription(description);
			expense.setDate(date);

			session.update(expense);

			tx.commit();
			session.close();

			resp.sendRedirect("viewExpenses");

		} catch (Exception e) {

			e.printStackTrace();
		}
	}
}