<%-- 
    Document   : contacto
    Created on : 27/08/2026, 6:24:24 p. m.
    Author     : kenny
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Safe check - Contacto</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="Css/contacto.css">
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
        <div class="contact-container">

            <div class="contact-header">
                <h1>CONTACTO</h1>
                <p>¿Tienes dudas, sugerencias o necesitas más información?</p>
                <p>Estamos aquí para ayudarte.</p>
            </div>

            <div class="contact-grid">

                <div class="contact-info">
                    <div class="info-item">
                        <div class="info-icon">
                            <svg viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="#2b3647"
                                stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path
                                    d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z">
                                </path>
                            </svg>
                        </div>
                        <div class="info-text">
                            <h3>Teléfono</h3>
                            <p>3003953567</p>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">
                            <svg viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="#2b3647"
                                stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                                </path>
                                <polyline points="22,6 12,13 2,6"></polyline>
                            </svg>
                        </div>
                        <div class="info-text">
                            <h3>Correo electrónico</h3>
                            <p class="email-text">samueldavidromerorodrigues9@gmail.com</p>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">
                            <svg viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="#2b3647"
                                stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="18" cy="5" r="3"></circle>
                                <circle cx="6" cy="12" r="3"></circle>
                                <circle cx="18" cy="19" r="3"></circle>
                                <line x1="8.59" y1="13.51" x2="15.42" y2="17.49"></line>
                                <line x1="15.41" y1="6.51" x2="8.59" y2="10.49"></line>
                            </svg>
                        </div>
                        <div class="info-text">
                            <h3>Redes sociales</h3>
                            <div class="social-link">
                                <svg width="16" height="16" fill="#2b3647" viewBox="0 0 24 24">
                                    <path
                                        d="M22 12c0-5.52-4.48-10-10-10S2 6.48 2 12c0 4.84 3.44 8.87 8 9.8V15H8v-3h2V9.5C10 7.57 11.57 6 13.5 6H16v3h-2c-.55 0-1 .45-1 1v2h3v3h-3v6.95c4.56-.93 8-4.96 8-9.75z" />
                                </svg>
                                <span>Samuel Romero</span>
                            </div>
                        </div>
                    </div>
                </div>

                <form class="contact-form" action="#" method="POST">
                    <div class="form-row">
                        <input type="text" placeholder="Nombre completo" required>
                        <input type="email" placeholder="Correo electrónico" required>
                    </div>
                    <input type="text" placeholder="Asunto" required>
                    <textarea placeholder="Escribe tu mensaje aquí..." rows="5" required></textarea>
                    <button type="submit" class="btn-submit">ENVIAR MENSAJE</button>
                </form>

            </div>

            <div class="help-banner">
                <div class="help-left">
                    <div class="help-logo-box">
                        <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2">
                            <rect x="3" y="3" width="7" height="7" rx="1" />
                            <rect x="14" y="3" width="7" height="7" rx="1" />
                            <rect x="3" y="14" width="7" height="7" rx="1" />
                            <path d="M14 14h3v3h-3zM19 19h2v2h-2zM14 19h2v2h-2zM19 14h2v2h-2z" />
                        </svg>
                    </div>
                    <div class="help-text">
                        <h3>¿Necesitas ayuda con Safe Check?</h3>
                        <p>Nuestro equipo está listo para brindarte el soporte que necesitas y resolver cualquier
                            inquietud sobre la plataforma.</p>
                    </div>
                </div>
                <a href="#mas-info" class="btn-more-info">MÁS INFORMACIÓN</a>
            </div>

        </div>
    </main>

    <footer class="footer-simple">
        SENA 2026
    </footer>

</body>

</html>
