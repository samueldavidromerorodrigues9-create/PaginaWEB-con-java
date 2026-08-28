<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Evaluar en qué paso del proceso se encuentra el usuario
    String paso = request.getAttribute("paso") != null ? request.getAttribute("paso").toString() : "1";
    String correoIngresado = request.getAttribute("correo") != null ? request.getAttribute("correo").toString() : "";
%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Safe Check - Recuperar Contraseña</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="Css/recuperar.css">
    <link rel="icon" type="image/x-icon" href="imagenes/logotipo.png">
</head>

<body>

    <div class="login-container">
        <div class="login-logo-box">
            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2.5">
                <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
            </svg>
        </div>

        <% if (paso.equals("1")) { %>
            <!-- PASO 1: SOLICITAR CÓDIGO DE VERIFICACIÓN -->
            <h1 class="login-title">¿Olvidaste tu contraseña?</h1>
            <p class="login-subtitle">Ingresa tu correo registrado y te enviaremos un código de verificación de 6 dígitos.</p>

            <form class="login-form" action="RecuperarPasswordController" method="POST">
                <input type="hidden" name="accion" value="enviarCodigo">

                <div class="input-group">
                    <label for="email">Correo electrónico</label>
                    <div class="input-wrapper">
                        <span class="input-icon">
                            <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2"
                                stroke-linecap="round" stroke-linejoin="round">
                                <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
                                <polyline points="22,6 12,13 2,6"></polyline>
                            </svg>
                        </span>

                        <input type="email"
                               id="email"
                               name="txtCorreo"
                               placeholder="ejemplo@correo.com"
                               value="<%= correoIngresado %>"
                               required>
                    </div>
                </div>

                <button type="submit" class="btn-login-submit">
                    ENVIAR CÓDIGO
                </button>
            </form>

        <% } else if (paso.equals("2")) { %>
            <!-- PASO 2: INGRESAR CÓDIGO Y NUEVA CONTRASEÑA -->
            <h1 class="login-title">Validar Código</h1>
            <p class="login-subtitle">Ingresa el código enviado a <strong><%= correoIngresado %></strong> y tu nueva contraseña.</p>

            <form class="login-form" action="RecuperarPasswordController" method="POST">
                <input type="hidden" name="accion" value="validarCodigoYCambiar">
                <input type="hidden" name="txtCorreo" value="<%= correoIngresado %>">

                <!-- Campo del Código -->
                <div class="input-group">
                    <label for="codigo">Código de Verificación (6 dígitos)</label>
                    <div class="input-wrapper">
                        <span class="input-icon">
                            <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2"
                                stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="20 6 9 17 4 12"></polyline>
                            </svg>
                        </span>

                        <input type="text"
                               id="codigo"
                               name="txtCodigo"
                               placeholder="Ej: 482901"
                               maxlength="6"
                               style="letter-spacing: 4px; font-weight: 600;"
                               required>
                    </div>
                </div>

                <!-- Campo de Nueva Contraseña -->
                <div class="input-group">
                    <label for="nuevaPassword">Nueva Contraseña</label>
                    <div class="input-wrapper">
                        <span class="input-icon">
                            <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2"
                                stroke-linecap="round" stroke-linejoin="round">
                                <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                                <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                            </svg>
                        </span>

                        <input type="password"
                               id="nuevaPassword"
                               name="txtNuevaPassword"
                               placeholder="Ingresa tu nueva contraseña"
                               required>
                    </div>
                </div>

                <button type="submit" class="btn-login-submit">
                    RESTABLECER CONTRASEÑA
                </button>
            </form>
        <% } %>

        <!-- Mensajes de Estado (Éxito / Error) -->
        <%
            if (request.getAttribute("mensajeExito") != null) {
                out.print("<div class='alert-msg success'>" + request.getAttribute("mensajeExito") + "</div>");
            }
            if (request.getAttribute("mensajeError") != null) {
                out.print("<div class='alert-msg error'>" + request.getAttribute("mensajeError") + "</div>");
            }
        %>

        <div class="separator">
            <span>o</span>
        </div>

        <a href="login.jsp" class="btn-register-outline">
            ← Cancelar y Volver
        </a>
    </div>

</body>

</html>