
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>${title}</title>
        <link rel="stylesheet" href="assets/css/bootstrap.min.css"/>
        <script src="assets/js/bootstrap.bundle.min.js"></script>
    </head>
    <body>    
        <nav class="navbar navbar-expand-lg bg-body-tertiary">
            <div class="container-fluid">
                <a class="navbar-brand" href="home">
                    <img src="assets/icon/logo.png" width="70" height="70" alt="alt"/>
                </a>
                
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0" style="margin: 0 auto">
                        <li class="nav-item">
                          <a class="nav-link active" aria-current="page" href="home">Home</a>
                        </li>

                        <c:if test="${user==null}">
                            <li class="nav-item">
                              <a class="nav-link" href="login">Login</a>
                            </li>
                        </c:if>
                        <c:if test="${user!=null}">
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                  Hi ${user.splitName(user.getName())}
                                </a>
                                <ul class="dropdown-menu">
                                        <li><a class="dropdown-item" href="#">Profile</a></li>
                                        <li><a class="dropdown-item" href="logout">Logout</a></li>
                                </ul>
                            </li>
                        </c:if>
                  </ul>
                </div>
            </div>
          </nav>