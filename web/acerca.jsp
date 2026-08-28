<%-- 
    Document   : acerca
    Created on : 27/08/2026, 6:23:25 p. m.
    Author     : kenny
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Safe check</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="Css/acerca.css">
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
            <span class="brand-name">SAFE CHECK</span>
        </div>

        <nav class="nav-links">
            <a href="index.jsp" class="active">INICIO</a>
            <a href="acerca.jsp" class="active">ACERCA DE</a>
            <a href="contacto.jsp" class="active">CONTACTO</a>
        </nav>

        <div class="nav-right">
            <a href="login.html" class="btn-black">INGRESAR</a>
        </div>
    </header>

    <main class="main-content">
        <section class="safe-check-section">
            <h2 class="section-title">¿QUÉ PUEDES HACER CON SAFE CHECK?</h2>
            <div class="title-underline"></div>

            <div class="features-container">
                <div class="feature-card">
                    <div class="icon-container">
                        <svg viewBox="0 0 24 24" width="36" height="36" fill="none" stroke="#2b3647" stroke-width="2">
                            <rect x="3" y="3" width="7" height="7"></rect>
                            <rect x="14" y="3" width="7" height="7"></rect>
                            <rect x="14" y="14" width="7" height="7"></rect>
                            <rect x="3" y="14" width="7" height="7"></rect>
                        </svg>
                    </div>
                    <h3>Registro con QR</h3>
                    <p>Escanea códigos QR para registrar entradas y salidas de forma rápida y segura.</p>
                </div>

                <div class="feature-card">
                    <div class="icon-container">
                        <svg viewBox="0 0 24 24" width="36" height="36" fill="none" stroke="#2b3647" stroke-width="2">
                            <circle cx="12" cy="12" r="10"></circle>
                            <polyline points="12 6 12 12 16 14"></polyline>
                        </svg>
                    </div>
                    <h3>Control de asistencia</h3>
                    <p>Gestiona y controla la asistencia en tiempo real de usuarios o estudiantes.</p>
                </div>

                <div class="feature-card">
                    <div class="icon-container">
                        <svg viewBox="0 0 24 24" width="36" height="36" fill="none" stroke="#2b3647" stroke-width="2">
                            <line x1="18" y1="20" x2="18" y2="10"></line>
                            <line x1="12" y1="20" x2="12" y2="4"></line>
                            <line x1="6" y1="20" x2="6" y2="14"></line>
                        </svg>
                    </div>
                    <h3>Reportes y estadísticas</h3>
                    <p>Visualiza reportes y estadísticas de asistencia de manera organizada.</p>
                </div>

                <div class="feature-card">
                    <div class="icon-container">
                        <svg viewBox="0 0 24 24" width="36" height="36" fill="none" stroke="#2b3647" stroke-width="2">
                            <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                        </svg>
                    </div>
                    <h3>Seguridad de datos</h3>
                    <p>La información está protegida y solo es accesible para usuarios autorizados.</p>
                </div>

                <div class="feature-card">
                    <div class="icon-container">
                        <svg viewBox="0 0 24 24" width="36" height="36" fill="none" stroke="#2b3647" stroke-width="2">
                            <rect x="2" y="3" width="20" height="14" rx="2" ry="2"></rect>
                            <line x1="8" y1="21" x2="16" y2="21"></line>
                            <line x1="12" y1="17" x2="12" y2="21"></line>
                        </svg>
                    </div>
                    <h3>Accesible en cualquier lugar</h3>
                    <p>Plataforma web responsive accesible desde cualquier dispositivo con internet.</p>
                </div>
            </div>
        </section>
    </main>

    <footer class="footer-simple">
        SENA 2026
    </footer>

</body>

</html>
