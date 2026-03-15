package com.LiJie.week2.homework;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;

// 新增注解映射，无需修改 web.xml，访问路径 /week2/student
@WebServlet("/week2/student")
public class StudentInfoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // 解决中文乱码
        response.setContentType("text/html;charset=UTF-8");

        // 模仿赖永鑫的写法：先 include 加载 register.jsp 表单
        RequestDispatcher dispatcher = request.getRequestDispatcher("/week2/register.jsp");
        try {
            dispatcher.include(request, response);
        } catch (ServletException e) {
            System.out.println("JSP路径错误，真实路径：/week2/register.jsp");
            e.printStackTrace();
        }

        PrintWriter out = response.getWriter();

        // 在 JSP 表单下方，输出学生信息（和 HelloServlet 结构完全一致）
        out.println("<div style='margin-top:20px;border-top:1px solid #ccc;padding-top:10px;'>");
        out.println("<p>Name : " + "LiJie" + "</p >");
        out.println("<p>ID : " + "2024061010000319" + "</p >");
        out.println("<p>Date and Time : " + new Date() + "</p >");
        out.println("</div>");
    }

    // 模仿 HelloServlet，处理 POST 提交
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        doGet(request, response);
    }
}