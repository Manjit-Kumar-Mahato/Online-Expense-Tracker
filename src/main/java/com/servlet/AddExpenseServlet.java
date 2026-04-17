package com.servlet;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.db.HibernateUtil;
import com.entity.Expense;
import com.entity.User;

@WebServlet("/addExpense")
public class AddExpenseServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();

		User user = (User) session.getAttribute("loginUser");

		String title = req.getParameter("title");
		String amountStr = req.getParameter("amount");
		String category = req.getParameter("category");
		String dateStr = req.getParameter("date");
		String description = req.getParameter("description");

		try {

			double amount = Double.parseDouble(amountStr);

			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
			Date date = sdf.parse(dateStr);

			Session hSession = HibernateUtil.getSessionFactory().openSession();
			Transaction tx = hSession.beginTransaction();

			Expense expense = new Expense();
			expense.setTitle(title);
			expense.setAmount(amount);
			expense.setCategory(category);
			expense.setDate(date);
			expense.setDescription(description);
			expense.setUser(user);

			hSession.save(expense);

			tx.commit();
			hSession.close();

			session.setAttribute("successMsg", "Expense Added Successfully");
			resp.sendRedirect("dashboard.jsp");

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}