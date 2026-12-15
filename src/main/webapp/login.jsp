<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Iniciar Sesión</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <style>
    body {
      background-image: url('${pageContext.request.contextPath}/img/san_agustin.png');
      background-size: cover;
      background-position: center;
      background-attachment: fixed;
      min-height: 100vh;
    }
    body::before {
      content: '';
      position: fixed;
      inset: 0;
      background: rgba(0,0,0,0.5);
      z-index: 0;
    }
    .login-card {
      max-width: 420px;
      margin: 80px auto;
      position: relative;
      z-index: 1;
      background: rgba(255,255,255,0.95) !important;
    }
  </style>
</head>
<body>
<div class="login-card card shadow">
  <div class="card-header bg-dark text-white text-center py-3">
    <h5 class="mb-0"><i class="bi bi-shield-lock"></i> Acceso al Sistema SAC</h5>
    <small>Municipalidad de San Agustín de Cajas</small>
  </div>
  <div class="card-body p-4">

    <c:if test="${not empty error}">
      <div class="alert alert-danger"><i class="bi bi-exclamation-circle"></i> ${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/auth/login" method="post">
      <div class="mb-3">
        <label class="form-label">Correo electrónico</label>
        <div class="input-group">
          <span class="input-group-text"><i class="bi bi-envelope"></i></span>
          <input type="email" name="correo" class="form-control" required autofocus
                 placeholder="usuario@sac.gob.pe">
        </div>
      </div>
      <div class="mb-3">
        <label class="form-label">Contraseña</label>
        <div class="input-group">
          <span class="input-group-text"><i class="bi bi-key"></i></span>
          <input type="password" name="password" class="form-control" required placeholder="••••••••">
        </div>
      </div>
      <button class="btn btn-primary w-100 mt-2" type="submit">
        <i class="bi bi-box-arrow-in-right"></i> Ingresar
      </button>
    </form>

    <hr>
    <div class="text-center">
      <small class="text-muted">¿Ciudadano? No necesita cuenta.</small><br>
      <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-link btn-sm">
        <i class="bi bi-arrow-left"></i> Volver al inicio
      </a>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
