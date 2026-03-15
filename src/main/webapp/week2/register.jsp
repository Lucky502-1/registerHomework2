<%--
  Created by IntelliJ IDEA.
  User: Lucky
  Date: 2026/3/15
  Time: 20:49
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>New User Registration</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        $(document).ready(function() {
            $("form").submit(function(e) {
                let isValid = true;
                let username = $("#username").val().trim();
                let password = $("#password").val();
                let email = $("#email").val();
                let birthdate = $("#birthdate").val();

                // 用户名校验
                if (username === "") {
                    alert("Username is required!");
                    isValid = false;
                }

                // 密码校验
                if (password.length < 8) {
                    alert("Password must be at least 8 characters!");
                    isValid = false;
                }

                // 邮箱校验
                let emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (!emailRegex.test(email)) {
                    alert("Please enter a valid email!");
                    isValid = false;
                }

                // 生日格式校验 (yyyy-mm-dd)
                let dateRegex = /^\d{4}-\d{2}-\d{2}$/;
                if (!dateRegex.test(birthdate)) {
                    alert("Birthdate must be in yyyy-mm-dd format!");
                    isValid = false;
                }

                if (!isValid) {
                    e.preventDefault(); // 阻止表单提交
                }
            });
        });
    </script>
</head>
<body>
<h3>New User Registration!</h3>
<form method="post" action="">
    <input type="text" id="username" name="username" placeholder="Username"><br>
    <input type="password" id="password" name="password" placeholder="password"><br>
    <input type="email" id="email" name="email" placeholder="Email"><br>
    <label>Gender:</label>
    <input type="radio" name="gender" value="male" checked> Male
    <input type="radio" name="gender" value="female"> Female<br>
    <input type="text" id="birthdate" name="birthdate" placeholder="Date of Birth (yyyy-mm-dd)"><br>
    <input type="submit" value="Register">
</form>
</body>
</html>
