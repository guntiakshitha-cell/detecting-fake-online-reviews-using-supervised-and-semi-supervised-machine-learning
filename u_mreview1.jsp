<title>Review Post Status</title>

<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*,javax.servlet.http.*" %>
<%@ page import="java.sql.*"%>
<%@ include file="connect.jsp" %>
<%@ page import="java.util.Date" %>


<%
							
    String pname=request.getParameter("pname");
	String desc=request.getParameter("tcomment");

	
	String user=(String)application.getAttribute("user");
	String loc=(String)application.getAttribute("loc");
					
					
			try {

						String type="No";
						
						SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
						SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
						Date now = new Date();
						String strDate = sdfDate.format(now);
						String strTime = sdfTime.format(now);
						String dt = strDate + "   " + strTime;
						
						PreparedStatement ps=connection.prepareStatement("insert into m_reviews (user,mname,pdesc,dt,type,region) values(?,?,?,?,?,?)");
						ps.setString(1,user);
						ps.setString(2,pname);	
						ps.setString(3,desc);
						ps.setString(4,dt);
						ps.setString(5,"Positive");
					    ps.setString(6,loc);
					
						ps.executeUpdate();
						
			%> 
		<p align="left">Reviewed Successfully</p>
	    <p align="left"><a href="u_all_movies.jsp">Back</a></p>
			<%
					   }
					   
					catch (Exception e) 
					{
						out.println(e.getMessage());
						e.printStackTrace();
					}
%>
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  