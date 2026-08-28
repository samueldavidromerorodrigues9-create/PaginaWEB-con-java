<%-- 
    Document   : index
    Created on : 20/08/2026, 8:23:43 p. m.
    Author     : kenny
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Safe Check</title>
    <link rel="stylesheet" href="Css/Principal.css">
    <link rel="icon" type="image/x-icon" href="imagenes/logotipo.png">
</head>

<body>


    <header class="navbar">
        <div class="nav-left">
            <div class="qr-minilogo">

                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <rect x="3" y="3" width="7" height="7" rx="1" />
                    <rect x="14" y="3" width="7" height="7" rx="1" />
                    <rect x="3" y="14" width="7" height="7" rx="1" />
                    <path d="M14 14h3v3h-3zM19 19h2v2h-2zM14 19h2v2h-2zM19 14h2v2h-2z" />
                </svg>
            </div>
            <span class="brand-name" href="Principal.html">SAFE CHECK</span>
        </div>

        <nav class="nav-links">
            <a href="index.jsp" class="active">INICIO</a>
            <a href="acerca.jsp" class="active">ACERCA DE</a>
            <a href="contacto.jsp" class="active">CONTACTO</a>
        </nav>

        <div class="nav-right">
            <a href="login.jsp" class="btn-negro">INGRESAR</a>
        </div>
    </header>


    <main class="welcome-container">
        <div class="main-logo-box">
            <svg width="50" height="50" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <rect x="3" y="3" width="7" height="7" rx="1" />
                <rect x="14" y="3" width="7" height="7" rx="1" />
                <rect x="3" y="14" width="7" height="7" rx="1" />
                <path d="M14 14h3v3h-3zM19 19h2v2h-2zM14 19h2v2h-2zM19 14h2v2h-2z" />
            </svg>
        </div>

        <h1 class="welcome-title">BIENVENIDO</h1>

        <p class="welcome-text">
            Sistema de escáner QR para control de acceso y registro de entradas.
            Proyecto desarrollado en el SENA.
        </p>

        <a href="#explorar" class="btn-negro btn-explorar">EXPLORAR</a>
    </main>


    <footer class="footer-simple">
        SENA 2026
    </footer>

</body>

</html>