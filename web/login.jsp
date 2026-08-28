<%-- 
    Document   : login
    Created on : 20/08/2026, 8:26:14 p. m.
    Author     : kenny
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- 
    Document   : Index
    Created on : 20/08/2026, 7:19:54 p. m.
    Author     : kenny
--%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Safe Check - Iniciar Sesión</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
   <link rel="stylesheet" href="Css/login.css">
    <link rel="icon" type="image/x-icon" href="imagenes/logotipo.png">
</head>

<body>

    <div class="login-container">
        <div class="login-logo-box">
            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2.5">
                <rect x="3" y="3" width="7" height="7" rx="1.5" />
                <rect x="14" y="3" width="7" height="7" rx="1.5" />
                <rect x="3" y="14" width="7" height="7" rx="1.5" />
                <path d="M14 14h3v3h-3zM19 19h2v2h-2zM14 19h2v2h-2zM19 14h2v2h-2z" />
            </svg>
        </div>

        <h1 class="login-title">Iniciar sesión</h1>
        <p class="login-subtitle">Ingresa tus credenciales para acceder a Safe Check</p>

       <form class="login-form" action="ValidarAcceso" method="GET">

    <div class="input-group">
        <label for="email">Correo electrónico</label>

        <div class="input-wrapper">

            <span class="input-icon">
                <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2"
                            stroke-linecap="round" stroke-linejoin="round">
                            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                            </path>
                            <polyline points="22,6 12,13 2,6"></polyline>
                        </svg>
            </span>

            <input type="email"
                   id="email"
                   name="txtUsuario"
                   placeholder="Ingresa tu correo electrónico"
                   required>

        </div>
    </div>


    <div class="input-group">
        <label for="password">Contraseña</label>

        <div class="input-wrapper">

            <span class="input-icon">
                <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2"
                            stroke-linecap="round" stroke-linejoin="round">
                            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                            <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                        </svg>
            </span>

            <input type="password"
                   id="password"
                   name="txtPassword"
                   placeholder="Ingresa tu contraseña"
                   required>

            <button type="button" class="btn-toggle-password">
                <!-- SVG -->
            </button>

        </div>
    </div>


    <div class="forgot-container">
        <a href=recuperar.jsp class="forgot-link">
            ¿Olvidaste tu contraseña?
        </a>
    </div>


    <button type="submit" class="btn-login-submit">
        INICIAR SESIÓN
    </button>
    <%
       if(request.getAttribute("mensaje")!=null)
        out.print("<div id='errorPas'>"+request.getAttribute("mensaje")+"</div>");
        
        %>
</form>

        <div class="separator">
            <span>o</span>
        </div>

        <a href="registro.jsp" class="btn-register-outline">
            <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#111111" stroke-width="2"
                stroke-linecap="round" stroke-linejoin="round">
                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                <circle cx="12" cy="7" r="4"></circle>
            </svg>
            Registrarse
        </a>
    </div>

</body>

</html>