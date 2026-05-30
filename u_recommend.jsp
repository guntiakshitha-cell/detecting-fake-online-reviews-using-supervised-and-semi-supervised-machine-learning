<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Recommend Product</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-titillium-250.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<script language="javascript" type="text/javascript">
function valid()
{
var na3=document.s.rto.value;
if(na3=="--select--")

{
alert("Please Select User");
document.s.rto.focus();
return false;
}
}
</script>


<style type="text/css">
<!--
.style2 {font-size: 40px}
.style3 {font-size: 35px; color: #fc6400; }
.style9 {font-size: 20px}
.style10 {
	font-family: "Times New Roman", Times, serif;
	color: #000000;
	font-weight: bold;
}
.style21 {color: #000000}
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
          <p align="center" class="style3">Recommend Product</p>
          <p>&nbsp;</p>
		  





<%
    String pname=request.getParameter("pn");
%>		
 
<form name="s" action="u_recommend1.jsp" method="post" id="form1" onSubmit="return valid()"  ons target="_top">		  
<table width="428" border="0" align="center">
              <tr>
                <td width="215" height="35" bgcolor="#9eb8dd"><div align="center" class="style10 style6 style15 style16 style13 style9 style21"><strong>Product Name </strong></div></td>
                <td width="203" bgcolor="#00FFFF"><span class="style19">
                  <label>
                  <input type="text" name="pname" value="<%=pname%>" readonly="readonly" style="width:175px" />
                  </label>
                </span></td>
              </tr>
			  
			  			  
              <tr>
                <td width="215" height="35" bgcolor="#9eb8dd"><div align="center" class="style10 style16 style6 style15 style21 style13 style9"><strong>Recommend to </strong></div></td>
                <td bgcolor="#00FFFF"><select name="rto" style="width:175px" >
                  <option>--select--</option>
				  
				  
				  
<%@ include file="connect.jsp" %>
<%
try{

	String uuu=null;
	String uname1 = (String)application.getAttribute("user");
	
	Statement stmt1=connection.createStatement();
	String strQuery1 = "select name from user where name!='"+uname1+"' ";
	ResultSet rs1 = stmt1.executeQuery(strQuery1);
	while(rs1.next())
	{
		String username = rs1.getString(1);
		
		
%>
                  <option> <%=username%></option>
<%
		
	}
%>
                </select></td>
             </tr>
              <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
              </tr>
              <tr>
                <td>&nbsp;</td>
                <td><label>
                  <input type="submit" name="Submit" value="Recommend" />
                </label></td>
              </tr>
</table>
</form>		  

<%
	  
connection.close();
}
         
catch(Exception e)
{
out.println(e.getMessage());
}
%>




















          <p align="right"><a href="u_search_post.jsp" class="style9">Back</a></p>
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
