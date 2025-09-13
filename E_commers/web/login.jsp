<%@ include file="db.jsp" %>
<%@ page import="java.sql.*" %>

<%
   if(request.getParameter("submit")!=null){
      String email=request.getParameter("email");
      String pass=request.getParameter("password");
      
      try{
         PreparedStatement ps=conn.prepareStatement("SELECT * FROM users WHERE email=? AND password=?");
         ps.setString(1,email);
         ps.setString(2,pass);
         ResultSet rs=ps.executeQuery();
         if(rs.next()){
            session.setAttribute("userId", rs.getInt("id"));
            response.sendRedirect("products.jsp");
         } else {
            out.println("<p style='color:red;text-align:center;'>Invalid login</p>");
         }
      } catch(Exception e){
         out.println("Error: "+e);
      }
   }
%>

<html>
<head>
<title>Login Page</title>
<style>
* {
  padding:0;
  margin:0;
  color:#1a1f36;
  box-sizing:border-box;
  font-family:Arial, sans-serif;
}
body {
  background:#fff;
  min-height:100%;
}
h1 { color:#5469d4; text-align:center; }
.login-root {
  display:flex;
  width:100%;
  min-height:100vh;
  justify-content:center;
  align-items:center;
}
.formbg {
  background:#fff;
  padding:40px;
  border-radius:5px;
  box-shadow:0px 0px 10px gray;
  width:350px;
}
input {
  width:100%;
  padding:10px;
  margin-top:10px;
  margin-bottom:20px;
  border:1px solid #ccc;
  border-radius:4px;
}
input[type=submit] {
  background:#5469d4;
  color:white;
  font-weight:bold;
  cursor:pointer;
}
.reset-pass {
  text-align:right;
  font-size:12px;
}
.footer-link {
  text-align:center;
  margin-top:20px;
  font-size:14px;
}
</style>
</head>
<body>
  <div class="login-root">
    <div class="formbg">
      <h1>Login Form</h1>
      <form method="post">
        <label>Email</label>
        <input type="email" name="email">
        <div class="reset-pass">
          <a href="#">Forgot your password?</a>
        </div>
        <label>Password</label>
        <input type="password" name="password">
        <div>
          <input type="checkbox" name="remember"> Stay signed in for a week
        </div>
        <input type="submit" name="submit" value="Continue">
      </form>
      <div class="footer-link">
        <span>Don't have an account? <a href="register.jsp">Sign up</a></span><br><br>
        <a href="#">Contact</a> | 
        <a href="#">Privacy & terms</a>
      </div>
    </div>
  </div>
</body>
</html>
