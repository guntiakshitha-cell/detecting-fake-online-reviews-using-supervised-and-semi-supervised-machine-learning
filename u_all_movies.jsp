<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>View Movies</title>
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
.style11 {color: #000000}
.style12 {color: #FFFFFF}
.style13 {color: #0000FF}
.style15 {font-weight: bold}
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
          <p align="center" class="style3">View All Released Movies</p>
          <p>&nbsp;</p>
		  


<table width="604" height="93" border="1.5" align="center" cellpadding="0" cellspacing="0">
    <tr bgcolor="#00FF33">
       <td width="21" height="45"  bgcolor="#9eb8dd"><div align="center" class="style13 style9 style10"><strong>Id  </strong></div></td>
       <td width="105" bgcolor="#9eb8dd"><div align="center" class="style13 style9 style10"><strong>Movie Name  </strong></div></td>
	   <td width="117" bgcolor="#9eb8dd"><div align="center" class="style13 style9 style10"><strong>Ticket Price(Rs.)</strong></div></td>
       <td width="58" bgcolor="#9eb8dd"><div align="center" class="style13 style9 style10"><strong>Released Date  </strong></div></td>
	   <td width="92" bgcolor="#9eb8dd"><div align="center" class="style13 style9 style10"><strong>View Details</strong></div></td>
    </tr>		  
		  
<%@ include file="connect.jsp" %>
            <%@ page import="java.io.*"%>
            <%@ page import="java.util.*" %>
            <%@ page import="java.util.Date" %>
            <%@ page import="com.oreilly.servlet.*"%>
            <%@ page import ="java.text.SimpleDateFormat" %>
            <%@ page import ="javax.crypto.Cipher" %>
            <%@ page import ="javax.crypto.spec.SecretKeySpec" %>
            <%@ page import ="java.security.KeyPairGenerator,java.security.KeyPair,java.security.Key" %>
			<%@ page import ="org.bouncycastle.util.encoders.Base64" %>
			<%@ page import ="javax.crypto.spec.SecretKeySpec" %>
			<%@ page import="java.sql.*,java.util.Random,java.security.KeyPair,java.security.KeyPairGenerator,java.security.NoSuchAlgorithmException,java.security.PublicKey,javax.crypto.Cipher,javax.crypto.NoSuchPaddingException" %>                      
<%	  
			  
	String s1="",s2="",s3="",s4="",s5="",s6="",s8,s9="",s10,s11,s12,s13;
	int i=0,j=1,k=0,s7=0;
	String user=(String)application.getAttribute("user");

 try 
	{		
      	   
		                SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
						SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
						Date now = new Date();
						String strDate = sdfDate.format(now);
						String strTime = sdfTime.format(now);
						String dt = strDate + "   " + strTime;
						
						
		   
		   /*String query2="select * from movies "; 
           Statement st2=connection.createStatement();
           ResultSet rs2=st2.executeQuery(query2);
	       if ( rs2.next()!=true )
	       {
%>
<p align="center" class="style15">You Have Not Created Any Posts</p>
<%
		   }
		   */
		   
		   String query="select * from movies "; 
           Statement st=connection.createStatement();
           ResultSet rs=st.executeQuery(query);
	while ( rs.next() )
	   {
		i=rs.getInt(1);
		s2=rs.getString(2);//
		s3=rs.getString(3);//
		s4=rs.getString(4);//
		s5=rs.getString(5);//date
		s6=rs.getString(6);//
		s7=rs.getInt(7);//
		s8=rs.getString(8);//
		
		Date date1 = sdfDate.parse(s5);//release date 
		Date date2 = sdfDate.parse(strDate);//current date
		
		        /*String keys="q2e34rrfgfgfgg2a";
      			byte[] keyValue = keys.getBytes();
      			Key key = new SecretKeySpec(keyValue, "AES");
      			Cipher c = Cipher.getInstance("AES");
      			c.init(Cipher.ENCRYPT_MODE, key);
      			
				String decs6 = new String(Base64.decode(s6.getBytes()));
		        */
		
		if ( (date1.compareTo(date2)<0) || (date1.compareTo(date2)==0) )// date1 is lesser than current date2 or equals
		{
		  int updateRank=s7+1;

%>


                    
                    <tr>
                      <td height="46" bgcolor="#00FFFF"><div align="center" class="style10 style9 style11"><%=j%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style10 style9 style11"><%=s2%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style10 style9 style11"><%=s4%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style10 style9 style11"><%=s5%></div></td>
                      <td bgcolor="#00FFFF"><div align="center" class="style12 style10 style9"><a href="u_mov_details.jsp?mname=<%=s2%>&rank=<%=updateRank%>">Click here</a></div></td>
		           </tr>
<%

  j=j+1;}
		
		
	  }
	  
	  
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
