<%@include file="config.jsp"%>

<%
	if(request.getParameter("submit")!=null){
		String name = request.getParameter("fullname");
		String email = request.getParameter("emailid");
		String contactno = request.getParameter("contactnumber");
		String password = request.getParameter("inputuserpwd");
		ResultSet rs = con.createStatement().executeQuery("select id from users where email='"+email+"'");
		if(!rs.next()){
			int n = con.createStatement().executeUpdate("insert into users(name,email,contactno,password) values('"+name+"','"+email+"','"+contactno+"','"+password+"')");
			if(n>0){
    			out.print("<script>alert('You are registered successfully');</script>");
				out.print("<script type='text/javascript'>document.location ='login.jsp';</script>");
			}
			else{
				out.print("<script>alert('Not register something went worng');</script>");
				out.print("<script type='text/javascript'>document.location ='signup.jsp';</script>");
			} 
		} 
		else{
 			out.print("<script>alert('Email id already registered with another account. Please try  with another email id.');</script>");
    		out.print("<script type='text/javascript'> document.location ='signup.jsp'; </script>");   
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
    <title>AyurCart | User Sign up</title>
	<link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
	<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
	<link href="css/styles.css" rel="stylesheet" />
	<script src="js/jquery.min.js"></script>
	<script>
		function emailAvailability() {
			$("#loaderIcon").show();
			jQuery.ajax({
				url: "check_availability.jsp",
				data:'email='+$("#emailid").val(),
				type: "POST",
				success:function(data){
					$("#user-email-status").html(data);
					$("#loaderIcon").hide();
				},
				error:function (){}
			});
		}
	</script>
</head>
<body>
	<%@include file="header.jsp"%>
	<header class="bg-dark py-5">
    	<div class="container px-4 px-lg-5 my-5">
			<div class="text-center text-white">
            	<h1 class="display-4 fw-bolder">User Signup</h1>
				<p class="lead fw-normal text-white-50 mb-0">One Time Registration is Required for Shopping</p>
           	</div>
		</div>
		<section class="py-5">
        	<div class="container px-4  mt-5">
				<form method="post" name="signup">
     				<div class="row">
         				<div class="col-2" style="color: white; font-weight: bold;">Full Name</div>
         				<div class="col-6"><input type="text" name="fullname" class="form-control" required ></div>
     				</div>
       				<div class="row mt-3">
         				<div class="col-2" style="color: white; font-weight: bold;">Email ID</div>
         				<div class="col-6"><input type="email" name="emailid" id="emailid" class="form-control" onBlur="emailAvailability()" required> <span id="user-email-status" style="font-size:12px;"></span></div>
					</div>
					<div class="row mt-3">
         				<div class="col-2" style="color: white; font-weight: bold;">Contact Number</div>
         				<div class="col-6"><input type="text" name="contactnumber" pattern="^[6789]\d{9}$" title="10 numeric characters only" class="form-control" required></div>
     				</div>
					<div class="row mt-3">
         				<div class="col-2" style="color: white; font-weight: bold;">Password</div>
         				<div class="col-6"><input type="password" name="inputuserpwd" class="form-control" required></div>
     				</div>
					<div class="row mt-3">
                 		<div class="col-4">&nbsp;</div>
         				<div class="col-6"><input type="submit" name="submit" id="submit" class="btn btn-primary" required></div>
     				</div>
 				</form>
			</div>
		</div>
	</section>
	<%@include file="footer.jsp"%>
	<script src="js/bootstrap.bundle.min.js"></script>
	<script src="js/scripts.js"></script>
</body>
</html>
