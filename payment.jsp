<%@include file="config.jsp"%>

<%
	if(session.getAttribute("id")==null){
		response.sendRedirect("index.jsp");
		return;
	}

	if(session.getAttribute("address")==null){
    	out.print("<script type='text/javascript'> document.location ='checkout.jsp'; </script>");
	}    

	if(request.getParameter("submit")!=null){
		String pt = request.getParameter("paymenttype");
		
		if(pt.equals("Cash on Delivery (COD)")){
			ResultSet rs = con.createStatement().executeQuery("SELECT `AUTO_INCREMENT` FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'ayurcart_db' AND TABLE_NAME = 'orders'");
			rs.next();
			int oid = rs.getInt(1);
	
			int orderno = 100000 + (int)(Math.random() * ((999999 - 100000) + 1));
			int userid = Integer.parseInt(session.getAttribute("id").toString());
			int address = Integer.parseInt(session.getAttribute("address").toString());
			float totalamount = Float.parseFloat(session.getAttribute("gtotal").toString());
			String txntype = request.getParameter("paymenttype");
			String txnno = "-";
			PreparedStatement ps = con.prepareStatement("insert into orders(orderNumber,userId,addressId,totalAmount,txnType,txnNumber) values(?,?,?,?,?,?)");
			ps.setInt(1, orderno);
			ps.setInt(2, userid);
			ps.setInt(3, address);
			ps.setFloat(4, totalamount);
			ps.setString(5, txntype);
			ps.setString(6, txnno);
			int n = ps.executeUpdate();
			
			if(n>0){
				con.createStatement().executeUpdate("insert into ordersdetails (orderId,userId,productId,quantity) select "+oid+",userID,productId,productQty from cart where userID="+userid);
				n = con.createStatement().executeUpdate("delete from cart where userID="+userid);
				if (n>0) {
					session.removeAttribute("address");
					session.removeAttribute("gtotal");
					out.print("<script>alert('Your order successfully placed. Order number is "+orderno+"')</script>");
	    			out.print("<script type='text/javascript'> document.location ='my-orders.jsp'; </script>");
				} 
			} 
			else{
				out.print("<script>alert('Something went wrong. Please try again');</script>");
	    		out.print("<script type='text/javascript'> document.location ='payment.jsp'; </script>");
			}
		}
		else{
			response.sendRedirect("credit-payment.jsp");
		}
	}
%>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="author" content="" />
    <title>AyurCart | Payment</title>
	<link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
	<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
	<link href="css/styles.css" rel="stylesheet" />
   	<script src="js/jquery.min.js"></script>
</head>
<body>
	<%@include file="header.jsp"%>
	<header class="bg-dark py-5">
    	<div class="container px-4 px-lg-5 my-5">
			<div class="text-center text-white">
            	<h1 class="display-4 fw-bolder">Payment</h1>
           	</div>
		</div>
	</header>
	<section class="py-5">
    	<div class="container px-4  mt-5">
			<form method="post" name="signup">
			<div class="row">
				<div class="col-2">Total Payment</div>
				<div class="col-6"><input type="text" name="totalamount" value="<%=session.getAttribute("gtotal")%>" class="form-control" readonly ></div>
			</div>
			<div class="row mt-3">
				<div class="col-2">Payment Type</div>
				<div class="col-6">
		            <select class="form-control" name="paymenttype" id="paymenttype" required>
		                <option value="">Select</option>
		                <option value="Debit/Credit Card">Debit/Credit Card</option>
		                <option value="Cash on Delivery (COD)">Cash on Delivery (COD)</option>
		            </select>
	         	</div>
			</div>
			<div class="row mt-3">
				<div class="col-4">&nbsp;</div>
				<div class="col-6"><input type="submit" name="submit" id="submit" class="btn btn-primary" required></div>
			</div>
			</form>
		</div>
	</section>
   	<%@include file="footer.jsp"%>
	<script src="js/bootstrap.bundle.min.js"></script>
	<script src="js/scripts.js"></script>
</body>
</html>
