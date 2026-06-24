<!DOCTYPE html>
<html lang="en">

<%
        String e1="",ut="";
        //check existing session
        session=request.getSession(false);
        if(session==null)
        {
            response.sendRedirect("../AuthError.jsp");
        }
        else
        {
            try
            {
                e1=session.getAttribute("email").toString();
                ut=session.getAttribute("usertype").toString();
                if(ut.equalsIgnoreCase("admin")==false)
                {
                    response.sendRedirect("../AuthError.jsp");
                    
                }
            }
            catch(NullPointerException e)
                {
                    response.sendRedirect("../AuthError.jsp"); 
                }
        }
        
       
        
%>

	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<meta name="format-detection" content="telephone=no">
	<meta name="apple-mobile-web-app-capable" content="yes">
	<meta name="author" content="">
	<meta name="keywords" content="">
	<meta name="description" content="">

	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet"
		integrity="sha384-4bw+/aepP/YC94hEpVNVgiZdgIC5+VKNBQNGCHeKRQN+PtmoHDEXuppvnDJzQIu9" crossorigin="anonymous">

        <link rel="stylesheet" type="text/css" href="../static/booksaw-1.0.0/css/normalize.css">
	<link rel="stylesheet" type="text/css" href="../static/booksaw-1.0.0/icomoon/icomoon.css">
        <link rel="stylesheet" type="text/css" href="../static/booksaw-1.0.0/css/vendor.css">
	<link rel="stylesheet" type="text/css" href="../static/booksaw-1.0.0/style.css">

</head>

<body data-bs-spy="scroll" data-bs-target="#header" tabindex="0">

	<div id="header-wrap">

		<div class="top-content">
			<div class="container-fluid">
				<div class="row">
					<div class="col-md-6">
						<div class="social-links">
							<ul>
								<li>
									<a href="#"><i class="icon icon-facebook"></i></a>
								</li>
								<li>
									<a href="#"><i class="icon icon-twitter"></i></a>
								</li>
								<li>
									<a href="#"><i class="icon icon-youtube-play"></i></a>
								</li>
								<li>
									<a href="#"><i class="icon icon-behance-square"></i></a>
								</li>
							</ul>
						</div><!--social-links-->
					</div>
					<div class="col-md-6">
						<div class="right-element">
							<a href="#" class="user-account for-buy"><i
									class="icon icon-user"></i><span>Account</span></a>
							<a href="#" class="cart for-buy"><i class="icon icon-clipboard"></i><span>Cart:(0
									$)</span></a>

							<div class="action-menu">

								<div class="search-bar">
									<a href="#" class="search-button search-toggle" data-selector="#header-wrap">
										<i class="icon icon-search"></i>
									</a>
									<form role="search" method="get" class="search-box">
										<input class="search-field text search-input" placeholder="Search"
											type="search">
									</form>
								</div>
							</div>

						</div><!--top-right-->
					</div>

				</div>
			</div>
		</div><!--top-content-->

		<header id="header">
			<div class="container-fluid">
				<div class="row">

					<div class="col-md-2">
						<div class="main-logo">
							<a href="../static/booksaw-1.0.0/index.html"><img src="../static/booksaw-1.0.0/images/main-logo.png" alt="logo"></a>
						</div>

					</div>

					<div class="col-md-10">

						<nav id="navbar">
							<div class="main-menu stellarnav">
								<ul class="menu-list">
                                                                    <li class="menu-item active"><a href="AdminHome.jsp">Home</a></li>
									
									<li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">Book</a>
          <div class="dropdown-menu">
              <a class="dropdown-item" href="BookUpload.jsp">Add</a>
              <a class="dropdown-item" href="Managebooks.jsp">Manage</a>
            <div class="dropdown-divider"></div>
          </div>
        </li>

									<li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">Admin</a>
          <div class="dropdown-menu">
              <a class="dropdown-item" href="AdminReg.jsp">Add</a>
              <a class="dropdown-item" href="ShowAdmin.jsp">Show</a>
            <div class="dropdown-divider"></div>
          </div>
        </li>

									<li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">User</a>
          <div class="dropdown-menu">
              <a class="dropdown-item" href="UserRegad.jsp">Add</a>
              <a class="dropdown-item" href="ShowUser.jsp">Show</a>
            <div class="dropdown-divider"></div>
          </div>
        </li>

        <li class="menu-item"><a href="Confirm_delivery.jsp" class="nav-link">Confirm delivery</a></li>
        <li class="menu-item"><a href="ChangePassword.jsp" class="nav-link">Security</a></li>
                                                                        <li class="menu-item "><a href="../LogOut.jsp">Logout</a></li>
                                                                        
									
								</ul>

								<div class="hamburger">
									<span class="bar"></span>
									<span class="bar"></span>
									<span class="bar"></span>
								</div>

							</div>
						</nav>

					</div>

				</div>
			</div>
		</header>

	</div><!--header-wrap-->

	<section id="billboard">

		<div class="container">
			<div class="row">
				<div class="col-md-12">

					<button class="prev slick-arrow">
						<i class="icon icon-arrow-left"></i>
					</button>

					<div class="main-slider pattern-overlay">
						<div class="slider-item">
							<div class="banner-content">
								<h2 class="banner-title">Life of the Wild</h2>
								<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed eu feugiat amet, libero
									ipsum enim pharetra hac. Urna commodo, lacus ut magna velit eleifend. Amet, quis
									urna, a eu.</p>
								<div class="btn-wrap">
									<a href="#" class="btn btn-outline-accent btn-accent-arrow">Read More<i
											class="icon icon-ns-arrow-right"></i></a>
								</div>
							</div><!--banner-content-->
							<img src="../static/booksaw-1.0.0/images/main-banner1.jpg" alt="banner" class="banner-image">
						</div><!--slider-item-->

						<div class="slider-item">
							<div class="banner-content">
								<h2 class="banner-title">Birds gonna be Happy</h2>
								<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed eu feugiat amet, libero
									ipsum enim pharetra hac. Urna commodo, lacus ut magna velit eleifend. Amet, quis
									urna, a eu.</p>
								<div class="btn-wrap">
									<a href="#" class="btn btn-outline-accent btn-accent-arrow">Read More<i
											class="icon icon-ns-arrow-right"></i></a>
								</div>
							</div><!--banner-content-->
							<img src="../static/booksaw-1.0.0/images/main-banner2.jpg" alt="banner" class="banner-image">
						</div><!--slider-item-->

					</div><!--slider-->

					<button class="next slick-arrow">
						<i class="icon icon-arrow-right"></i>
					</button>

				</div>
			</div>
		</div>

	</section>

	<section id="client-holder" data-aos="fade-up">
		<div class="container">
			<div class="row">
				<div class="inner-content">
					<div class="logo-wrap">
						<div class="grid">
							<a href="#"><img src="../static/booksaw-1.0.0/images/client-image1.png" alt="client"></a>
							<a href="#"><img src="../static/booksaw-1.0.0/images/client-image2.png" alt="client"></a>
							<a href="#"><img src="../static/booksaw-1.0.0/images/client-image3.png" alt="client"></a>
							<a href="#"><img src="../static/booksaw-1.0.0/images/client-image4.png" alt="client"></a>
							<a href="#"><img src="../static/booksaw-1.0.0/images/client-image5.png" alt="client"></a>
						</div>
					</div><!--image-holder-->
				</div>
			</div>
		</div>
	</section>
        <div  style="min-height: fit-content;">
        
        
	