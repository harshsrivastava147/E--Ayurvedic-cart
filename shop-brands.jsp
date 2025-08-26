<%@include file="config.jsp"%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="author" content="" />
    <title>AyurCart - Category</title>
	<link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
	<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
	<link href="css/styles.css" rel="stylesheet" />
</head>
<body>
	<%@include file="header.jsp"%>
	<header class="bg-dark py-5">
    	<div class="container px-4 px-lg-5 my-5">
        	<div class="text-center text-white">
            	<h1 class="display-4 fw-bolder">Shop Brands</h1>
			</div>
       	</div>
	</header>
	<section class="py-5">
    	<div class="container px-4 px-lg-5 mt-5">
        	<div class="row gx-4 gx-lg-5 row-cols-2 row-cols-md-3 row-cols-xl-4 justify-content-center">
<% 
	ResultSet query = con.createStatement().executeQuery("select * from brand");
	int cnt=1;
	while(query.next()){
%> 
				<div class="col mb-5">
                	<div class="card h-100">
						<img src='images/brands/<%=query.getInt("id")%>.jpg'  alt='<%=query.getString("brandName")%>' width="150" style="display: block;margin-left: auto; margin-right: auto; width: 40%;">
						<div class="card-body p-4">
                        	<div class="text-center">
								<h5 class="fw-bolder"><%=query.getString("brandName")%></h5>
							</div>
						</div>
						<div class="card-footer p-4 pt-0 border-top-0 bg-transparent">
                        	<div class="text-center"><a class="btn btn-outline-dark mt-auto" href='brandwise-products.jsp?bid=<%=query.getInt("id")%>'>View options</a></div>
						</div>
					</div>
				</div>
<% 
	} 
%>
			</div>
		</div>
	</section>
   	<%@include file="footer.jsp"%>
	<script src="js/bootstrap.bundle.min.js"></script>
    <script src="js/scripts.js"></script>
</body>
</html>
