<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>View Purchased Products and Movies</title>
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
.style10 {font-family: "Times New Roman", Times, serif}
.style11 {color: #0000FF}
.style12 {color: #0000FF; font-family: "Times New Roman", Times, serif; }
.style13 {color: #0000FF; font-family: "Times New Roman", Times, serif; font-size: 20px; }
.style14 {color: #000000}
.style15 {color: #000000; font-family: "Times New Roman", Times, serif; font-size: 20px; }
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
          <p align="center" class="style3">&nbsp;</p>
          <p>&nbsp;</p>
		  
		  


<%@ include file="connect.jsp" %>  
<p>&nbsp;</p>
<p align="center" class="style3">View All My Booked Movies</p>
<p>&nbsp;</p>		
		
<table width="610" border="1.5" cellpadding="0" cellspacing="0" align="center">
         <tr bgcolor="#00FF33">
           <td width="50" height="54" bgcolor="#9eb8dd"><div align="center" class="style12 style10 style9 style11">Id  </div></td>
		   <td width="152" bgcolor="#9eb8dd"><div align="center" class="style12 style10 style9 style11">Movie Name </div></td>
           <td width="135" bgcolor="#9eb8dd"><div align="center" class="style12 style10 style9 style11">Booked User</div></td>
		   <td width="135" bgcolor="#9eb8dd"><div align="center" class="style12 style10 style9 style11">No. of Ticket(s)</div></td>
           <td width="164" bgcolor="#9eb8dd"><div align="center" class="style12 style10 style9 style11">Booked Date</div></td>
		   <td width="97" bgcolor="#9eb8dd"><div align="center" class="style12 style10 style9 style11">Booking Price</div></td>
		 </tr>

<%	  

try
{
	String user=(String)application.getAttribute("user");		  
	String ss1="",ss2="",ss3="",ss4="",ss5="",ss6="";
	int i=0,jj=1,kk=0;

  
			
      	                    String query1="select * from book where user='"+user+"' "; 
						   	Statement st1=connection.createStatement();
						   	ResultSet rs1=st1.executeQuery(query1);
					   		while ( rs1.next() ) 
			                {
				                 i=rs1.getInt(1);
								ss2=rs1.getString(2);//name
								ss3=rs1.getString(3);//name
								ss4=rs1.getString(4);//mail
								ss5=rs1.getString(5);
								ss6=rs1.getString(6);
								
		
		
		%>
                    
                    <tr>
                      <td height="44" bgcolor="#00FFFF"><div align="center" class="style6 style12 style5 style7 style13 style10 style9 style14"><%=jj%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style6 style12 style5 style7 style13 style10 style9 style14"><%=ss2%></div></td>
					  <td width="135" align="center" bgcolor="#00FFFF"><a href="u_user_profile.jsp?user=<%=ss4%>&type=<%="one"%>" class="style15"><%=ss4%></a></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style6 style12 style5 style7 style13 style10 style9 style14"><%=ss3%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style6 style12 style5 style7 style13 style10 style9 style14"><%=ss5%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style6 style12 style5 style7 style13 style10 style9 style14"><%=ss6%></div></td>
	      </tr>
					  
        <%
		
	  jj=jj+1;}
           connection.close();
          }
         
          catch(Exception e)
          {
            out.println(e.getMessage());
          }
%>
        </table>























          <p align="right"><a href="u_main.jsp" class="style9">Back</a></p>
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
