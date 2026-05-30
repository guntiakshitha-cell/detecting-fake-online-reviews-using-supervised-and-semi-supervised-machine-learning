<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Interesting and Un-Interesting Movies</title>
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
.style11 {font-family: "Times New Roman", Times, serif}
.style12 {color: #0000FF}
.style13 {color: #000000}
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
          <li class="active"><a href="a_login.jsp"><span>admin</span></a></li>
          <li><a href="u_login.jsp"><span>User</span></a></li>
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
          <p align="center" class="style3">View All Interesting Movies</p>
          <p>&nbsp;</p>
		  

<table width="610" border="1.5" cellpadding="0" cellspacing="0" align="center">
         <tr bgcolor="#00FF33">
           <td width="50" height="54" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>Id  </strong></div></td>
           <td width="135" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>Movie Name  </strong></div></td>
		   <td width="152" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>Ticket Price </strong></div></td>
		   <td width="152" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>No. of Time Booked </strong></div></td>
           <td width="127" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>Rank </strong></div></td>
		   <td width="134" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>Ratings</strong></div></td>
		 </tr>

<%@ include file="connect.jsp" %>                      
<%	  
			  
	String s1="",s2="",s3="",s4="",s5="",s6="",s7="",s8,s9="",s10,s11,s12,s13;
	int i=0,j=1,k=0,count=0;

 try 
	{		
      	                    
							
							
							
							String query="select * from movies "; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while ( rs.next() ) 
			                {
				                 i=rs.getInt(1);
								s2=rs.getString(2);//name
								s3=rs.getString(4);//name
								s4=rs.getString(7);//mail
								
							String query3="select * from book where mname='"+s2+"' "; 
						   	Statement st3=connection.createStatement();
						   	ResultSet rs3=st3.executeQuery(query3);
					   		while ( rs3.next() ) 
			                {
							  count++;
                            }
							if(count>3)
							{
%>							
							<tr>
                      <td height="44" bgcolor="#00FFFF"><div align="center" class="style7 style5 style6 style10 style9 style11 style13"><%=j%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style7 style5 style6 style10 style9 style11 style13"><%=s2%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style7 style5 style6 style10 style9 style11 style13"><%=s3%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style7 style5 style6 style10 style9 style11 style13"><%=count%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style7 style5 style6 style18 style10 style9 style11 style13"><%=s4%></div></td>
					  <td bgcolor="#00FFFF">    
				  
			            
			            <span class="style14 style10 style9 style11 style13">
			            <%
		int rank=Integer.parseInt(s4);
					 
    if(rank==3)
    {
    	%>
                        <input  name="image2" type="image" src="Gallery/1.png" width="30" height="30" />
                        <%
    }
    if(rank>3 && rank<=6)
    {

    	%>
                        <input  name="image2" type="image" src="Gallery/2.png" width="80" height="30" />
                        <%
    }
    if(rank>6 && rank<=9)
    {
    	%>
                        <input  name="image2" type="image" src="Gallery/3.png" width="100" height="30" />
                        <%
    }
    if(rank>9 && rank<=12)
    {
    	%>
                        <input  name="image2" type="image" src="Gallery/4.png" width="120" height="30" />
                        <%
    }
    if(rank>12 && rank<=15)
    {
    	%>
                        <input  name="image2" type="image" src="Gallery/5.png" width="140" height="30" />
                        <%
    }
    if(rank>15)
    {
    	%>
                        <input  name="image2" type="image" src="Gallery/6.png" width="170" height="30" />
                        <%
    }
    %>                      
                      </span></td>
	      </tr>
					  
        <%
		
	                 j=j+1;
							}
							
							count=0;
							
							}
							
%>
</table>
<p>&nbsp;</p>
<p>&nbsp;</p>
<p align="center" class="style3">View All Un-Interesting Movies</p>
		  

<table width="610" border="1.5" cellpadding="0" cellspacing="0" align="center">
         <tr bgcolor="#00FF33">
           <td width="50" height="54" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>Id  </strong></div></td>
           <td width="135" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>Movie Name  </strong></div></td>
		   <td width="152" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>Ticket Price </strong></div></td>
		   <td width="152" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>No. of Time Booked </strong></div></td>
           <td width="127" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>Rank </strong></div></td>
		   <td width="134" bgcolor="#9eb8dd"><div align="center" class="style9 style19 style10 style11 style12"><strong>Ratings</strong></div></td>
		 </tr>

<%	  
			  
	String ss1="",ss2="",ss3="",ss4="";
	int i1=0,j1=1,k1=0,count1=0;

      	                    
							
							
							
							String query1="select * from movies "; 
						   	Statement st1=connection.createStatement();
						   	ResultSet rs1=st1.executeQuery(query1);
					   		while ( rs1.next() ) 
			                {
				                 i1=rs1.getInt(1);
								ss2=rs1.getString(2);//name
								ss3=rs1.getString(4);//name
								ss4=rs1.getString(7);//mail
								
							String query31="select * from book where mname='"+ss2+"' "; 
						   	Statement st31=connection.createStatement();
						   	ResultSet rs31=st31.executeQuery(query31);
					   		while ( rs31.next() ) 
			                {
							  count1++;
                            }
							
							if(count1<=3)
							{ 
%>							
							<tr>
                      <td height="44" bgcolor="#00FFFF"><div align="center" class="style7 style5 style6 style10 style9 style11 style13"><%=j1%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style7 style5 style6 style10 style9 style11 style13"><%=ss2%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style7 style5 style6 style10 style9 style11 style13"><%=ss3%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style7 style5 style6 style10 style9 style11 style13"><%=count1%></div></td>
					  <td bgcolor="#00FFFF"><div align="center" class="style7 style5 style6 style18 style10 style9 style11 style13"><%=ss4%></div></td>
					  <td bgcolor="#00FFFF">    
				  
			            
			            <span class="style14 style10 style9 style11 style13">
			            <%
		int rank=Integer.parseInt(ss4);
					 
    if(rank==3)
    {
    	%>
                        <input  name="image2" type="image" src="Gallery/1.png" width="30" height="30" />
                        <%
    }
    if(rank>3 && rank<=6)
    {

    	%>
                        <input  name="image2" type="image" src="Gallery/2.png" width="80" height="30" />
                        <%
    }
    if(rank>6 && rank<=9)
    {
    	%>
                        <input  name="image2" type="image" src="Gallery/3.png" width="100" height="30" />
                        <%
    }
    if(rank>9 && rank<=12)
    {
    	%>
                        <input  name="image2" type="image" src="Gallery/4.png" width="120" height="30" />
                        <%
    }
    if(rank>12 && rank<=15)
    {
    	%>
                        <input  name="image2" type="image" src="Gallery/5.png" width="140" height="30" />
                        <%
    }
    if(rank>15)
    {
    	%>
                        <input  name="image2" type="image" src="Gallery/6.png" width="170" height="30" />
                        <%
    }
    %>                      
                      </span></td>
	      </tr>
					  
        <%
		
	                 j1=j1+1;
							}
							count1=0;								
		
		
		}           
		
           connection.close();
          }
         
          catch(Exception e)
          {
            out.println(e.getMessage());
          }
%>
</table>




















          <p align="right"><a href="a_main.jsp" class="style9">Back</a></p>
        </div>
      </div>
      <div class="sidebar">
        <div class="gadget">
          <h2 class="star"><span>Admin</span> Menu</h2>
          <div class="clr"></div>
          <ul class="sb_menu">
            <li><a href="a_main.jsp"><span>Admin Main</span></a></li>
            <li><a href="a_login.jsp"><span>Log Out</span></a></li>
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
