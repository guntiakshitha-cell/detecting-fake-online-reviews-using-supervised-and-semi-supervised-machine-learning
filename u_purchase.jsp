<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Prchase Product</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-titillium-250.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>


<style type="text/css">
<!--
.style2 {font-size: 40px}
.style3 {font-size: 35px; color: #fc6400; }
.style9 {font-size: 20px}
.style11 {font-size: 20px; color: #FF0000; }
.style12 {font-size: 15px; }
.style13 {color: #0000FF}
.style14 {color: #FF0000}
-->
</style>
</head>
<body>
<div class="main">
  <div class="header">
    <div class="header_resize">
      <div class="logo">
        <h1><a href="index.html" class="style2">Detection of fake online reviews using semi supervised and supervised learning</a></h1>
      </div>
      
      <div class="clr"></div>
      <div class="menu_nav">
        <ul>
          <li><a href="index.html"><span>Home Page</span></a></li>
          <li><a href="a_login.jsp"><span>admin</span></a></li>
          <li class="active"><a href="u_login.jsp"><span>User</span></a></li>
        </ul>
      </div>
      <div class="clr"></div>
      <div class="slider">
        <div id="coin-slider"> <a href="#"><img src="images/slide1.jpg" width="960" height="320" alt="" /></a> <a href="#"><img src="images/slide2.jpg" width="960" height="320" alt="" /></a> <a href="#"><img src="images/slide3.jpg" width="960" height="320" alt="" /></a> </div>
        <div class="clr"></div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="content">
    <div class="content_resize">
      <div class="mainbar">
        <div class="article">
          <p align="center" class="style3">Product Purchase</p>
          <p>&nbsp;</p>
		  





<%@ include file="connect.jsp" %>
            <%@ page import="java.util.*"%>
            <%@ page import="java.text.*"%>
            <%@ page import="java.util.Date"%>
            <%@ page import="java.sql.*"%>
            <%@ page import="com.oreilly.servlet.*,java.lang.*,java.text.SimpleDateFormat,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
            <%@ page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec"%>
            <%@ page import="org.bouncycastle.util.encoders.Base64"%>
            <%@ page import="java.util.Random,java.io.PrintStream, java.io.FileOutputStream, java.io.FileInputStream, java.security.DigestInputStream, java.math.BigInteger, java.security.MessageDigest, java.io.BufferedInputStream" %>
            
<%

			   
    try
	{
			int amount1 =0,amount2 =0,pprice=0,uamount=0,sub=0,rk=0;
			int accno=0;
  			String s1,s2,s3,s4;
			String pname=request.getParameter("pn");
			//int usid=Integer.parseInt(request.getParameter("usid"));
			
			String user=(String)application.getAttribute("user");
			
			
			Statement stmt = connection.createStatement();
			String sql="SELECT * FROM account where user='"+user+"' ";
			ResultSet rs =stmt.executeQuery(sql);
			if(rs.next()==true)
			{
			
			
								uamount=Integer.parseInt(rs.getString(8));				
																
								String sql2="SELECT pprice,rank FROM products where pname='"+pname+"' ";
								ResultSet rs2 =stmt.executeQuery(sql2);
								if(rs2.next()==true)
								{
								
										
										pprice=Integer.parseInt(rs2.getString(1));
										
										if(pprice>uamount)
										{
											

%>
   <span class="style13"> <span class="style11">Insufficiant Amount !!!</span> <br /> 
   <span class="style11">Still need <%= (pprice-uamount)%></span> </span> 
   
     <p><a href="u_add_money.jsp?type=<%="two"%>" class="style12">Add Amount</a></p>
	 <p align="right"><a href="u_search_post.jsp" class="style9">Back </a></p>

<%

                                         }
										else
										{
												
												sub=uamount-pprice;
												String leftamount=String.valueOf(sub);
												
												String sql22="Update account set amount='"+leftamount+"'  where user='"+user+"' ";
												Statement stmt22 = connection.createStatement();
												stmt22.executeUpdate(sql22);
												
												SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
												SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
												Date now = new Date();
												String strDate = sdfDate.format(now);
												String strTime = sdfTime.format(now);
												String dt = strDate + "   " + strTime;
												
												     
																									
												PreparedStatement ps1=connection.prepareStatement("insert into buy(pname,user,date,price) values(?,?,?,?)");
														ps1.setString(1,pname);
														ps1.setString(2,user);
														ps1.setString(3,dt);
														ps1.setInt(4,pprice);
														
														
                                                     int x=ps1.executeUpdate();
													 if(x>0) {
													 
													 String task="Purchased";
													 String strQuery222 = "insert into transaction(user,pname,task,dt) values('"+user+"','"+pname+"','"+task+"','"+dt+"')";
													 connection.createStatement().executeUpdate(strQuery222);
													 
													     
					
					
																   
%>
     <p align="center" class="style16 style9 style13">You Have Successfully Brought this Product</p>
     <p>&nbsp;</p>
     <p align="right"><a href="u_search_post.jsp" class="style9">Back </a></p>
     <br />
<%
															 }
													
																
											}
								
						
									}
					
					}
					
					else
					{
%>
     <p align="center" class="style16 style17 style9 style14">Account Not Found. Please Create Account First.</p>
     <p align="right"><a href="u_search_post.jsp" class="style9">Back </a></p>
     <br />
<%						
						
						
					}
									

					
		
		
		
		connection.close();
	}
	catch(Exception e)
	{
		out.print(e);
	}

%>
		  
























        </div>
      </div>
      <div class="sidebar">
        <div class="gadget">
          <h2 class="star"><span>User</span> Menu</h2>
          <div class="clr"></div>
          <ul class="sb_menu">
            <li><a href="u_main.jsp"><span>User Main</span></a></li>
            <li><a href="u_login.jsp"><span>Log Out</span></a></li>
          </ul>
        </div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="fbg"></div>
  <div class="footer">
    <div class="footer_resize">
      <div style="clear:both;"></div>
    </div>
  </div>
</div>
<div align=center></div>
</body>
</html>
