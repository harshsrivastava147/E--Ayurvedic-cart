<%@include file="config.jsp"%>

<%
	String pid = request.getParameter("pid");

	if(request.getParameter("wishlist")!=null){
		if(session.getAttribute("id")==null){
			out.print("<script>alert('Login is required to wishlist a product');</script>");						
		}
		else{
			String userid = session.getAttribute("id").toString();    
			ResultSet rs = con.createStatement().executeQuery("select id from wishlist where userId="+userid+" and productId="+pid);
			
			if(!rs.next()){
				con.createStatement().executeUpdate("insert into wishlist(userId,productId) values("+userid+","+pid+")");
				out.print("<script>alert('Product aaded in wishlist');</script>");
			  	out.print("<script type='text/javascript'> document.location ='my-wishlist.jsp'; </script>");
			} 
			else { 
				out.print("<script>alert('This product is already added in your wishlist.');</script>");
			}			
		}
	}

	if(request.getParameter("addtocart")!=null){
		if(session.getAttribute("id")==null){   
			out.print("<script>alert('Login is required to add a product in to the cart');</script>");
		} 
		else{
			String userid = session.getAttribute("id").toString();
			String pqty = request.getParameter("inputQuantity");  
			ResultSet rs = con.createStatement().executeQuery("select id,productQty from cart where userId="+userid+" and productId="+pid);
			if(!rs.next()){
				con.createStatement().executeUpdate("insert into cart(userID,productId,productQty) values("+userid+","+pid+","+pqty+")");
				out.print("<script>alert('Product added in cart');</script>");
  				out.print("<script type='text/javascript'> document.location ='my-cart.jsp'; </script>");
			} 
			else { 
				con.createStatement().executeUpdate("update cart set productQty=productqty+"+pqty+" where userId="+userid+" and productId="+pid);
				out.print("<script>alert('Cart updated successfully');</script>");
  				out.print("<script type='text/javascript'> document.location ='my-cart.jsp'; </script>");
			}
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
    <title>AyurCart | Product Details</title>
	<link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
	<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
	<link href="css/styles.css" rel="stylesheet" />
</head>
<body>
	<%@include file="header.jsp"%>

<% 
	ResultSet rs = con.createStatement().executeQuery("select products.id as pid,products.productImage1,products.productImage2,products.productImage3,products.productName,category.categoryName,brand.brandName as subcatname,products.mfgDate,products.expDate,brand.id as subid,category.id as catid,products.productPrice,products.productPriceBeforeDiscount,products.productAvailability,products.productDescription,products.shippingCharge from products join brand on products.brandId=brand.id join category on products.categoryId=category.id where products.id="+pid);
	rs.next();
	String catid = rs.getString("catid");
%>
	<form name="productdetails" method="post">
    	<section class="py-5">
            <div class="container px-4 px-lg-5 my-5">
                <div class="row gx-4 gx-lg-5 align-items-center">
                    <div class="col-md-6">
                    	<img class="card-img-top mb-5 mb-md-0" src='images/products/<%=rs.getString("productImage1")%>' alt='<%=rs.getString("productName")%>' width="500" height="600" style="border:solid 1px #000;"/>
						<img src='images/products/<%=rs.getString("productImage2")%>' width="291" style="border:solid 1px #000;">
						<img src='images/products/<%=rs.getString("productImage3")%>' width="292" style="border:solid 1px #000;">
                    </div>
                    <div class="col-md-6">
                        <div class="small mb-1"><strong>Category:</strong> <%=rs.getString("categoryName")%></div>
                        <div class="small mb-1"><strong>Brand:</strong> <%=rs.getString("subcatname")%></div>
                        <h1 class="display-5 fw-bolder"><%=rs.getString("productName")%></h1>
                        <div class="fs-5 mb-5">
                            <span class="text-decoration-line-through">&#8377; <%=rs.getString("productPriceBeforeDiscount")%></span>
                            <span>&#8377; <%=rs.getString("productPrice")%></span>
                            <div class="small mb-1"><strong>Shipping/Delivery Charges:</strong> <%=rs.getString("shippingCharge")%></div>
                        </div>
                        <p class="lead"><%=rs.getString("productDescription")%></p>
<% if(rs.getString("productAvailability").equals("In Stock")){ %>
                        <div class="d-flex">
							<input class="form-control text-center me-3" id="inputQuantity" name="inputQuantity" type="number" value="1" min=1 style="max-width: 3rem" />
                            <button class="btn btn-outline-dark flex-shrink-0" type="submit" name="addtocart"><i class="bi-cart-fill me-1"></i>Add to cart</button> &nbsp;<button class="btn btn-outline-dark flex-shrink-0" type="submit" name="wishlist"><i class="bi bi-heart"></i>Wishlist</button>
                        </div>
<% } else { %>
    					<h5 style="color:red;">Out of Stock</h5>
      					<button class="btn btn-outline-dark flex-shrink-0" type="submit" name="wishlist"><i class="bi bi-heart"></i>Wishlist</button>
<% } %>    
					</div>
              	</div>
          	</div>
       	</section>
   	</form>
	<section class="py-5 bg-light">
    	<div class="container px-4 px-lg-5 mt-5">
        	<h2 class="fw-bolder mb-4">Related products</h2>
            	<div class="row gx-4 gx-lg-5 row-cols-2 row-cols-md-3 row-cols-xl-4 justify-content-center">
<% 
	rs = con.createStatement().executeQuery("select products.id as pid,products.productImage1,products.productName,products.productPriceBeforeDiscount,products.productPrice from products where categoryId="+catid+" order by pid desc limit 8 ");
	int cnt=1;
	while(rs.next()){ 
%>
					<div class="col mb-5">
                        <div class="card h-100">
                            <img class="card-img-top" src='images/products/<%=rs.getString("productImage1")%>' alt='<%=rs.getString("productName")%>' width="350" height="300"/>
                            <div class="card-body p-4">
								<div class="text-center">
                                    <h5 class="fw-bolder"><%=rs.getString("productName")%></h5>
                                    <span class="text-decoration-line-through">&#8377; <%=rs.getString("productPriceBeforeDiscount")%></span>
                            		<span>&#8377; <%=rs.getString("productPrice")%></span>
                                </div>
                            </div>
                            <div class="card-footer p-4 pt-0 border-top-0 bg-transparent">
                                <div class="text-center"><a class="btn btn-outline-dark mt-auto" href='product-details.jsp?pid=<%=rs.getInt("pid")%>'>View options</a></div>
                            </div>
                        </div>
                    </div>
<% } %>

                </div>
            </div>
	</section>
	<%@include file="footer.jsp"%>
	<script src="js/bootstrap.bundle.min.js"></script>
	<script src="js/scripts.js"></script>
</body>
</html>
