package com.servlet;

import java.io.IOException;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;

import com.db.HibernateUtil;
import com.entity.Expense;

@WebServlet("/editExpense")
public class EditExpensesServlet extends HttpServlet {

	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {

		int id = Integer.parseInt(req.getParameter("id"));

		Session session = HibernateUtil.getSessionFactory().openSession();

		Expense expense = session.get(Expense.class, id);

		req.setAttribute("expense", expense);

		RequestDispatcher rd = req.getRequestDispatcher("edit_expenses.jsp");
		rd.forward(req, resp);

		session.close();
	}
}