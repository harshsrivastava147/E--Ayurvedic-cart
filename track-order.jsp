<%@include file="config.jsp"%>

<%
	if(session.getAttribute("id")==null){
		response.sendRedirect("index.jsp");
		return;
	}
%>
<script language="javascript" type="text/javascript">
	function f2(){
		window.close();
	}
	function f3(){
		window.print(); 
	}
</script>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<title>AyurCart - Track Order</title>
</head>
<body>
<div style="margin-left:50px;">
<%  
	String orderid = request.getParameter("oid");
	ResultSet ret = con.createStatement().executeQuery("select * from ordertrackhistory where ordertrackhistory.orderId ="+orderid);
	int cnt=1;
%>
<table border="1"  cellpadding="10" style="border-collapse: collapse; border-spacing:0; width: 100%; text-align: center;">
<tr align="center">
	<th colspan="4" >Tracking History of #<%=orderid%></th> 
</tr>
<tr>
	<th>#</th>
	<th>Remark</th>
	<th>Status</th>
	<th>Time</th>
</tr>
<%  
	while (ret.next()) { 
%>
<tr>
	<td><%=cnt++%></td>
 	<td><%=ret.getString("remark")%></td> 
  	<td><%=ret.getString("status")%><br><% if(ret.getString("canceledBy")!=null) out.print("By "+ret.getString("canceledBy"));%></td> 
	<td><%=ret.getString("postingDate")%></td> 
</tr>
<%	} %>
</table>
	<p><input name="Submit2" type="submit" class="txtbox4" value="Close" onClick="return f2();" style="cursor: pointer;"></p>
</div>
</body>
</html>

     