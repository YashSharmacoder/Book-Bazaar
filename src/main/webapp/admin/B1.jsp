
<html>
    <head>
        <link href="../boot/bootfile/css/bootstrap.css" rel="stylesheet" type="text/css"/>
        <script src="../boot/popper.min.js"></script>
        <script src="../boot/bootfile/js/bootstrap.bundle.js" ></script>
    </head>
    <body>

<nav class="navbar navbar-expand-lg bg-dark " data-bs-theme="dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">BookShop</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarColor02" aria-controls="navbarColor02" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarColor02">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
            <a class="nav-link active" href="AdminHome.jsp">Home
            <span class="visually-hidden">(current)</span>
          </a>
        </li>
       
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
         
        
        <li class="nav-item">
            <a class="nav-link" href="../LogOut.jsp">Logout</a>
        </li>
      </ul>
        
      
    </div>
  </div>
</nav>
<div class="row" style="min-height:  400px;">
