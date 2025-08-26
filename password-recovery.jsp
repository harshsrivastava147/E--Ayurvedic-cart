<%@include file="config.jsp"%>

<%
	if(request.getParameter("submit")!=null){
		String username = request.getParameter("emailid");
		String cnumber = request.getParameter("phoneno");
		String newpassword = request.getParameter("inputPassword");
		ResultSet ret = con.createStatement().executeQuery("SELECT id FROM users WHERE email='"+username+"' and contactno='"+cnumber+"'");

		if(ret.next()){
			con.createStatement().executeUpdate("update users set password='"+newpassword+"' WHERE email='"+username+"' and contactno='"+cnumber+"'");
			out.print("<script>alert('Password reset successfully.');</script>");
			out.print("<script type='text/javascript'> document.location ='login.jsp'; </script>");
		}
		else{
			out.print("<script>alert('Invalid Email or Reg Contact Number');</script>");
			out.print("<script type='text/javascript'> document.location ='password-recovery.jsp'; </script>");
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
    <title>AyurCart | User Password Recovery</title>
	<link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
	<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
	<link href="css/styles.css" rel="stylesheet" />
	<script src="js/jquery.min.js"></script>
	<script type="text/javascript">
	function valid(){
 		if(document.passwordrecovery.inputPassword.value!= document.passwordrecovery.cinputPassword.value){
			alert("Password and Confirm Password Field do not match  !!");
			document.passwordrecovery.cinputPassword.focus();
			return false;
		}
		return true;
	}
	</script>
	<style type="text/css">
	    input { border:solid 1px #000; }
	</style>
</head>
<body>
	<%@include file="header.jsp"%>
	<header class="bg-dark py-5">
    	<div class="container px-4 px-lg-5 my-5">
			<div class="text-center text-white">
            	<h1 class="display-4 fw-bolder">User Password Recovery </h1>
			</div>
		</div>
  	</header>
	<section class="py-5">
    	<div class="container px-4  mt-5">
			<form method="post" name="passwordrecovery" onSubmit="return valid();">
			<div class="row mt-3">
         		<div class="col-2"><b>Email Id</b></div>
         		<div class="col-6"><input type="email" name="emailid" id="emailid" class="form-control"  required></div>
			</div>
			<div class="row mt-3">
				<div class="col-2"><b>Reg. Contact No.</b></div>
				<div class="col-6"><input type="text" name="phoneno" id="phoneno" class="form-control" required></div>
			</div>
			<div class="row mt-3">
				<div class="col-2"><b>New Password</b></div>
				<div class="col-6"><input type="password" name="inputPassword" id="inputPassword" class="form-control" required></div>
			</div>
			<div class="row mt-3">
				<div class="col-2"><b>Confirm Password</b></div>
				<div class="col-6"><input type="password" name="cinputPassword" id="cinputPassword" class="form-control" required></div>
			</div>
			<div class="row mt-3">
				<div class="col-4">&nbsp;</div>
			    <div class="col-6"><input type="submit" name="submit" id="submit" class="btn btn-primary" value="Submit" required></div>
			</div>
			</form>
		</div>
	</section>
	<%@include file="footer.jsp"%>
	<script src="js/bootstrap.bundle.min.js"></script>
	<script src="js/scripts.js"></script>
</body>
</html>
