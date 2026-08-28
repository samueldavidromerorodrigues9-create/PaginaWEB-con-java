<%-- 
    Document   : registro
    Created on : 21/08/2026, 10:11:01 p. m.
    Author     : kenny
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Safe Check - Registro de Usuario</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="Css/registro.css">
</head>

<body>

    <div class="login-container">
        <!-- Logo -->
        <div class="login-logo-box">
            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2.5">
                <rect x="3" y="3" width="7" height="7" rx="1.5" />
                <rect x="14" y="3" width="7" height="7" rx="1.5" />
                <rect x="3" y="14" width="7" height="7" rx="1.5" />
                <path d="M14 14h3v3h-3zM19 19h2v2h-2zM14 19h2v2h-2zM19 14h2v2h-2z" />
            </svg>
        </div>

        <h1 class="login-title">Crear cuenta</h1>
        <p class="login-subtitle">Ingresa tus datos para registrarte en la plataforma</p>

        <form class="login-form" action="RegistrosControler" method="POST">
            <input type="hidden" name="accion" value="registrar">

            <!-- Nombre Completo -->
            <div class="input-group">
                <label for="nombre">Nombre completo</label>
                <div class="input-wrapper">
                    <span class="input-icon">
                        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                            <circle cx="12" cy="7" r="4"></circle>
                        </svg>
                    </span>
                    <input type="text" id="nombre" name="txtNombre" placeholder="Ingresa tu nombre completo" required>
                </div>
            </div>

            <!-- Identificación (C.C) -->
            <div class="input-group">
                <label for="cedula">Cédula de Ciudadanía (C.C)</label>
                <div class="input-wrapper">
                    <span class="input-icon">
                        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2">
                            <rect x="3" y="4" width="18" height="16" rx="2"></rect>
                            <circle cx="9" cy="10" r="2"></circle>
                            <line x1="15" y1="8" x2="17" y2="8"></line>
                            <line x1="15" y1="12" x2="17" y2="12"></line>
                            <line x1="7" y1="16" x2="17" y2="16"></line>
                        </svg>
                    </span>
                    <input type="text" id="cedula" name="txtCedula" placeholder="Número de identificación" required>
                </div>
            </div>

            <!-- Correo Electrónico -->
            <div class="input-group">
                <label for="email">Correo electrónico</label>
                <div class="input-wrapper">
                    <span class="input-icon">
                        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2">
                            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
                            <polyline points="22,6 12,13 2,6"></polyline>
                        </svg>
                    </span>
                    <input type="email" id="email" name="txtEmail" placeholder="Ingresa tu correo" required>
                </div>
            </div>

            <!-- Teléfono -->
            <div class="input-group">
                <label for="telefono">Número de teléfono</label>
                <div class="input-wrapper">
                    <span class="input-icon">
                        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2">
                            <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path>
                        </svg>
                    </span>
                    <input type="tel" id="telefono" name="txtTelefono" placeholder="Ingresa tu teléfono" required>
                </div>
            </div>

            <!-- Fecha de Nacimiento -->
            <div class="input-group">
                <label for="fechaNacimiento">Fecha de nacimiento</label>
                <div class="input-wrapper">
                    <span class="input-icon">
                        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2">
                            <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                            <line x1="16" y1="2" x2="16" y2="6"></line>
                            <line x1="8" y1="2" x2="8" y2="6"></line>
                            <line x1="3" y1="10" x2="21" y2="10"></line>
                        </svg>
                    </span>
                    <input type="date" id="fechaNacimiento" name="txtFechaNacimiento" required>
                </div>
            </div>

            <!-- Sexo -->
            <div class="input-group">
                <label for="sexo">Sexo</label>
                <div class="input-wrapper">
                    <span class="input-icon">
                        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2">
                            <circle cx="12" cy="12" r="9"></circle>
                            <path d="M12 8v8M8 12h8"></path>
                        </svg>
                    </span>
                    <select id="sexo" name="txtSexo" class="input-select" required>
                        <option value="" disabled selected>Selecciona tu sexo</option>
                        <option value="M">Masculino</option>
                        <option value="F">Femenino</option>
                        <option value="O">Otro</option>
                    </select>
                </div>
            </div>

            <!-- Contraseña -->
            <div class="input-group">
                <label for="password">Contraseña</label>
                <div class="input-wrapper">
                    <span class="input-icon">
                        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2">
                            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                            <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                        </svg>
                    </span>
                    <input type="password" id="password" name="txtPassword" placeholder="Crea una contraseña" required>
                </div>
            </div>

            <!-- Verificación de Contraseña -->
            <div class="input-group">
                <label for="confirmPassword">Verificación de contraseña</label>
                <div class="input-wrapper">
                    <span class="input-icon">
                        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="#888888" stroke-width="2">
                            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                            <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                        </svg>
                    </span>
                    <input type="password" id="confirmPassword" name="txtConfirmPassword" placeholder="Confirma tu contraseña" required>
                </div>
            </div>

            <!-- Botón Registrar -->
            <button type="submit" class="btn-login-submit">REGISTRARSE</button>

            <%-- Mensajes opcionales desde el Servlet --%>
            <%
                if (request.getAttribute("mensaje") != null) {
                    out.print("<p style='color: red; font-size: 0.82rem; text-align: center; margin-top: 10px;'>" + request.getAttribute("mensaje") + "</p>");
                }
            %>
        </form>

        <div class="separator">
            <span>o</span>
        </div>

        <!-- Botón para volver al login -->
        <a href="login.jsp" class="btn-register-outline">
            Volver a Iniciar Sesión
        </a>
    </div>

</body>

</html>
