<%@include file="config.jsp"%>

<%
	if(session.getAttribute("aid")==null){
		response.sendRedirect("index.jsp");
		return;
	}
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="author" content="" />
    <title>AyurCart | Between Dates Sales Report</title>
	<link href="https://cdn.jsdelivr.net/npm/simple-datatables@latest/dist/style.css" rel="stylesheet" />
    <link href="css/admin-styles.css" rel="stylesheet" />
	<script src="js/all.min.js" crossorigin="anonymous"></script>
</head>
<body>
	<%@include file="admin-header.jsp"%>
	<div id="layoutSidenav">
   		<%@include file="admin-sidebar.jsp"%>
		<div id="layoutSidenav_content">
        	<main>
            	<div class="container-fluid px-4">
                	<h1 class="mt-4">B/w Dates Order Report</h1>
                    <ol class="breadcrumb mb-4">
                    	<li class="breadcrumb-item"><a href="admin-dashboard.jsp">Dashboard</a></li>
                            <li class="breadcrumb-item active">B/w Dates Order Report</li>
                        </ol>
                        <div class="card mb-4">
                            <div class="card-body">
								<form  method="post">                                
								<div class="row">
									<div class="col-2">From Date</div>
									<div class="col-4"><input type="date"  name="fromdate" class="form-control" required></div>
								</div>
								<div class="row" style="margin-top:1%;">
									<div class="col-2">To Date</div>
									<div class="col-4"><input type="date"  name="todate" class="form-control" required></div>
								</div>
								<div class="row" style="margin-top:1%;">
									<div class="col-6" align="center"><button type="submit" name="submit" class="btn btn-primary">Submit</button></div>
								</div>
								</form>
                            </div>
						</div>
                   	</div>
<% 
	if(request.getParameter("submit")!=null) { 
		String fdate = request.getParameter("fromdate");
		String tdate = request.getParameter("todate");
%>
					<div class="card-body">
						<h4 align="center" style="color:blue">Sales Report Form <%=fdate%> To <%=tdate%></h4>
						<hr>
                        <table id="datatablesSimple">
                        	<thead>
                            	<tr>
                                	<th>#</th>
                                    <th>Date</th>
                                    <th>Total Amount </th>
                               	</tr>
                           	</thead>

                            <tbody>
<% 
		ResultSet query = con.createStatement().executeQuery("SELECT sum(totalAmount) as totalamount,month(orderDate) as ordermonth,year(orderDate) as orderyear FROM orders where date(orderDate) between '"+fdate+"' and '"+tdate+"' group by ordermonth,orderyear");
		int cnt=1;
		float tamount=0, gamount=0;
		while(query.next()){
%>  
								<tr>
                                	<td><%=cnt++%></td>
                                    <td><%=query.getString("ordermonth")+"-"+query.getString("orderyear")%></td>
                                    <td><%=tamount=query.getFloat("totalamount")%></td>
                              	</tr>
<%
			gamount+=tamount;
		} 
%>
								<tr>
                                	<th colspan="2">Grand Total</th>
                                    <th><%=gamount%></th>
                               	</tr>
							</tbody>
                    	</table>
                   	</div>
<%	} %>
				</main>
            </div>
        </div>
        <script src="js/bootstrap.bundle.min.js"></script>
        <script src="js/admin-scripts.js"></script>
		<script src="https://cdn.jsdelivr.net/npm/simple-datatables@latest" crossorigin="anonymous"></script>
        <script src="js/datatables-simple-demo.js"></script>
    </body>
</html>