<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Add Movie</title>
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


var na1=document.s.mname.value;
if(na1=="")

{
alert("Please Write Movie Name");
document.s.mname.focus();
return false;
}
var na12=document.s.maname.value;
if(na12=="")

{
alert("Please Write Actor Name");
document.s.maname.focus();
return false;
}
var na13=document.s.mprice.value;
if(na13=="")

{
alert("Please Write Ticket Price");
document.s.mprice.focus();
return false;
}

var na3=document.s.mdt.value;
if(na3=="")

{
alert("Please Write Movie Release Date");
document.s.mdt.focus();
return false;
}


var na3=document.s.desc.value;
if(na3=="")

{
alert("Please Write Discription");
document.s.desc.focus();
return false;
}


var na2=document.s.pic.value;
if(na2=="")

{
alert("Please Add Pic");
document.s.pic.focus();
return false;
}


}
</script>

<style type="text/css">
<!--
.style2 {font-size: 40px}
.style3 {font-size: 35px; color: #fc6400; }
.style9 {font-size: 20px}
.style10 {font-family: "Times New Roman", Times, serif}
.style11 {color: #000000}
.style12 {font-family: "Times New Roman", Times, serif; font-size: 20px; }
.style14 {
	color: #FF0000;
	font-size: 18px;
}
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
          <p align="center" class="style3">Add Movie</p>
          <p>&nbsp;</p>
		  
		  



<form name="s" action="a_add_movie1.jsp" method="post" enctype="multipart/form-data"  onSubmit="return valid()"  ons target="_top">		  
 <table width="622" height="357" align="center">
                  
				  <tr>
				    <td height="50" bgcolor="#9eb8dd"><span class="style14">Enter Movie Religion </span> </td>
				    <td bgcolor="#66FFFF"><input type="text" name="rname" /></td>
		      </tr>
				  <tr>
                    <td width="212" height="50" bgcolor="#9eb8dd"><span class="style12 style10 style9 style11">Movie Name (required)</span></td>
                    <td width="398" bgcolor="#66FFFF"><input name="mname" class="text " id="name" /></td>
                  </tr>
				  
				  
				  
				  <tr>
                    <td width="212" height="50" bgcolor="#9eb8dd"><span class="style12 style10 style9 style11">Actor Name  (required)</span></td>
                    <td width="398" bgcolor="#66FFFF"><input name="maname" class="text " id="name" /></td>
                  </tr>
				  
				  <tr>
                    <td width="212" height="50" bgcolor="#9eb8dd"><span class="style12 style10 style9 style11">Ticket Price (required)</span></td>
                    <td width="398" bgcolor="#66FFFF"><input name="mprice" class="text " id="name" /></td>
                  </tr>
				  
				  <tr>
                    <td width="212" height="50" bgcolor="#9eb8dd"><span class="style12 style10 style9 style11">Release Date  (required)</span></td>
                    <td width="398" bgcolor="#66FFFF"><input name="mdt" class="text " id="name" placeholder="DD/MM/YYYY" /></td>
                  </tr>
				  
				   <tr>
                     <td height="66" bgcolor="#9eb8dd"><span class="style12 style10 style9 style11">
                       <label for="label">Movie Description</label>
                     </span></td>
                     <td bgcolor="#66FFFF"><span class="style12">
                       <textarea id="desc" name="desc" rows="3" cols="50"></textarea>
                     </span></td>
                  </tr>
				  
				  
				  
                  <tr>
                    <td height="72" bgcolor="#9eb8dd"><span class="style12 style10 style9 style11">Choose Movie image (required)</span></td>
                    <td bgcolor="#66FFFF"><input name="pic" type="file" class="text " id="pic" /></td>
                  </tr>
                 
                  
                  <tr>
				    <td><p>&nbsp;</p></td>
                    <td><p>&nbsp;</p>
                    <div align="left">
                      <input name="submit" type="submit" value="Add Movie" />
                      <span class="style19">(Movie Description will get Encrypted)</span></div></td>
                  </tr>
</table>		  
</form>		  




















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
