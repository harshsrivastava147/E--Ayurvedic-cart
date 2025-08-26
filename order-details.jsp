<%@include file="config.jsp"%>

<%
	if(session.getAttribute("id")==null){
		response.sendRedirect("index.jsp");
		return;
	}
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="author" content="" />
    <title>AyurCart | Order Details</title>
	<link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
	<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
	<link href="css/styles.css" rel="stylesheet" />
	<script src="js/jquery.min.js"></script>
	<script language="javascript" type="text/javascript">
		var popUpWin=0;
		function popUpWindow(URLStr, left, top, width, height){
 			if(popUpWin){
				if(!popUpWin.closed) popUpWin.close();
			}
			popUpWin = open(URLStr,'popUpWin', 'toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no,copyhistory=yes,width='+600+',height='+600+',left='+left+', top='+top+',screenX='+left+',screenY='+top+'');
		}
	</script>
</head>
<body>
	<%@include file="header.jsp"%>
	<header class="bg-dark py-5">
		<div class="container px-4 px-lg-5 my-5">
			<div class="text-center text-white">
            	<h1 class="display-4 fw-bolder">#<%=request.getParameter("ono")%> Order Details</h1>
			</div>
		</div>
   	</header>
	<section class="py-5">
    	<div class="container px-4  mt-5">
			<h5>Order Details</h5>
			<hr>
<%
	String uid = session.getAttribute("id").toString();
	String ono = request.getParameter("ono");
	ResultSet ret = con.createStatement().executeQuery("select *,orders.id as orderid from orders left join addresses on addresses.id=orders.addressId where orders.userId="+uid+" and orders.orderNumber='"+ono+"'");
	ret.next();
%>
			<div class="row">
				<div class="col-6">
					<table class="table table-bordered" border="1">
					<tr>
    					<th>Order Number</th>
    					<td><%=ret.getString("orderNumber")%></td>
					</tr>
					<tr>
    					<th>Order Date</th>
    					<td><%=ret.getString("orderDate")%></td>
					</tr>
					<tr>
    					<th>Total Amount</th>
    					<td><%=ret.getString("totalAmount")%></td>
					</tr>
					<tr>
    					<th>Txn Type</th>
    					<td><%=ret.getString("txnType")%></td>
					</tr>
					<tr>
    					<th>Txn Number</th>
    					<td><%=ret.getString("txnNumber")%></td>
					</tr>
					<tr>
    					<th>Status</th>
    					<td><%=ret.getString("orderStatus")==null?"Not Processed Yet":ret.getString("orderStatus")%><br>
							<a href="javascript:void(0);" onClick="popUpWindow('track-order.jsp?oid=<%=ret.getString("orderid")%>');" title="Track order" class="btn-upper btn btn-danger"> Track order</a>
                        </td>
					</tr>
    				</table>
				</div>
				<div class="col-6">
    				<table class="table table-bordered" border="1">
					<tr>
    					<th>Billing Address</th>
    					<td>
	    					<address>
	    					<%=ret.getString("billingAddress")%><br>
							<%=ret.getString("biilingCity")%>,<%=ret.getString("billingState")%><br>
							<%=ret.getString("billingPincode")%>,<%=ret.getString("billingCountry")%>
							</address>
    					</td>
					</tr>
					<tr>
    					<th>Shipping Address</th>
    					<td>
    						<address>
    						<%=ret.getString("shippingAddress")%><br>
							<%=ret.getString("shippingCity")%>,<%=ret.getString("shippingState")%><br>
							<%=ret.getString("shippingPincode")%>,<%=ret.getString("shippingCountry")%>
							</address>
    					</td>
					</tr>
					<tr>
						<td colspan="2"><a href="javascript:void(0);" onClick="popUpWindow('cancelorder.jsp?oid=<%=ret.getString("orderid")%>');" title="Cancel Order" class="btn-upper btn btn-danger">Cancel this Order</a></td>
					</tr>
    				</table>
				</div>
			</div>
			<div class="table-responsive">
        		<table class="table">
            	<thead>
                	<tr>
                    	<th colspan="4"><h4>Order Products / Items</h4></th>
                	</tr>
            	</thead>
                <thead>
                	<tr>
	                    <th>Product</th>
	                    <th>Product Name</th>
	                    <th>Product Price</th>
	                    <th>Quantity</th>
	                    <th>Total Amount</th>
                    </tr>
                </thead>
            	<tbody>
<% 
	ret=con.createStatement().executeQuery("select products.productName as pname,products.productName as proid,products.productImage1 as pimage,products.productPrice as pprice,ordersdetails.productId as pid,ordersdetails.id as cartid,products.productPriceBeforeDiscount,ordersdetails.quantity from ordersdetails join products on products.id=ordersdetails.productId where ordersdetails.userId="+uid+"  and ordersdetails.orderId="+request.getParameter("id"));
	float grantotal=0, totalamount=0;
	while (ret.next()) {
%>
 					<tr>
                    	<td class="col-md-2"><img src='images/products/<%=ret.getString("pimage")%>' alt='<%=ret.getString("pname")%>' width="100" height="100"></td>
						<td><a href='product-details.jsp?pid=<%=ret.getInt("pid")%>'><%=ret.getString("pname")%></a></td>
						<td>
                           <span class="text-decoration-line-through">&#8377; <%=ret.getString("productPriceBeforeDiscount")%></span>
                           <span>&#8377; <%=ret.getString("pprice")%></span>
                    	</td>
                    	<td><%=ret.getString("quantity")%></td>
                     	<td><%=totalamount=ret.getInt("quantity")*ret.getFloat("pprice")%></td>
					</tr>
<% 
		grantotal+=totalamount; 
	}
%>
					<tr>
    					<th colspan="4">Grand Total</th>
    					<th colspan="2"><%=grantotal%></th>
					</tr>
				</tbody>
        		</table>
    		</div>
		</div>
  	</section>
	<div id="myModal" class="modal fade" role="dialog">
  		<div class="modal-dialog">
			<div class="modal-content">
      			<div class="modal-header">
        			<button type="button" class="close" data-dismiss="modal">&times;</button>
        			<h4 class="modal-title">Modal Header</h4>
      			</div>
      			<div class="modal-body">
        			<p>Some text in the modal.</p>
      			</div>
      			<div class="modal-footer">
        			<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
      			</div>
    		</div>
		</div>
	</div>
   	<%@include file="footer.jsp"%>
    <script src="js/bootstrap.bundle.min.js"></script>
	<script src="js/scripts.js"></script>
</body>
</html>
