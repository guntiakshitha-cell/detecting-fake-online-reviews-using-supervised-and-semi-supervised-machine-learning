<title>Review Post Status</title>

<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*,javax.servlet.http.*" %>
<%@ page import="java.sql.*"%>
<%@ include file="connect.jsp" %>
<%@ page import="java.util.Date" %>


<%
					
					
			
    String pname=request.getParameter("pname");
	String rto=request.getParameter("rto");
	
	String user=(String)application.getAttribute("user");
					
					
try {
						
						SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
						SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
						Date now = new Date();
						String strDate = sdfDate.format(now);
						String strTime = sdfTime.format(now);
						String dt = strDate + "   " + strTime;
						
						PreparedStatement ps=connection.prepareStatement("insert into m_recommend (mname,rfrom,rto,dt) values(?,?,?,?)");
						ps.setString(1,pname);
						ps.setString(2,user);	
						ps.setString(3,rto);
						ps.setString(4,dt);
					
						int x=ps.executeUpdate();
						if(x>0)
						{
						
						  
							
							
							
			%> 
		<p align="left">Recommend Successfully</p>
	    <p align="left"><a href="u_all_movies.jsp">Back</a></p>
			<%
					   }
					   
					   
  }
					catch (Exception e) 
					{
						out.println(e.getMessage());
						e.printStackTrace();
					}
%>
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  