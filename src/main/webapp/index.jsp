<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Municipalidad de San Agustín de Cajas</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <style>
    body {
      background-image: url('${pageContext.request.contextPath}/img/san_agustin.png');
      background-size: cover;
      background-position: center;
      background-attachment: fixed;
    }
    body::before {
      content: '';
      position: fixed;
      inset: 0;
      background: rgba(0,0,0,0.45);
      z-index: 0;
    }
    nav, .container { position: relative; z-index: 1; }
    .hero {
      background: linear-gradient(135deg, rgba(26,82,118,0.85), rgba(46,134,193,0.85));
      color: #fff;
      padding: 60px 0 40px;
    }
    .card { background: rgba(255,255,255,0.93) !important; }
    .card-tipo { cursor: pointer; transition: transform .2s; }
    .card-tipo:hover { transform: translateY(-4px); }
  </style>
</head>
<body class="bg-light">

<!-- NAVBAR -->
<nav class="navbar navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/index.jsp">
      <i class="bi bi-building"></i> SAC - San Agustín de Cajas
    </a>
    <div>
      <c:choose>
        <c:when test="${not empty sessionScope.usuario}">
          <span class="text-light me-3"><i class="bi bi-person-circle"></i> ${sessionScope.usuario.nombreCompleto}</span>
          <a href="${pageContext.request.contextPath}/auth/logout" class="btn btn-outline-light btn-sm">
            <i class="bi bi-box-arrow-right"></i> Salir
          </a>
        </c:when>
        <c:otherwise>
          <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-outline-light btn-sm">
            <i class="bi bi-lock"></i> Acceso Personal
          </a>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</nav>

<!-- HERO -->
<section class="hero text-center">
  <div class="container">
    <h1 class="display-5 fw-bold"><i class="bi bi-people-fill"></i> Sistema de Atención Ciudadana</h1>
    <p class="lead">Municipalidad Distrital de San Agustín de Cajas</p>
  </div>
</section>

<div class="container mt-4">

  <!-- Alertas -->
  <c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show">
      <i class="bi bi-exclamation-triangle"></i> ${error}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>
  <c:if test="${not empty mensaje}">
    <div class="alert alert-success alert-dismissible fade show">
      <i class="bi bi-check-circle"></i> ${mensaje}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <div class="row g-4">

    <!-- Consultar estado -->
    <div class="col-md-5">
      <div class="card shadow-sm h-100">
        <div class="card-header bg-primary text-white">
          <i class="bi bi-search"></i> Consultar estado de solicitud
        </div>
        <div class="card-body">
          <form action="${pageContext.request.contextPath}/seguimiento/buscar" method="get">
            <label class="form-label fw-semibold">Código de seguimiento</label>
            <div class="input-group">
              <input type="text" name="codigo" class="form-control form-control-lg"
                     placeholder="Ej: SAC-20241207-0001" required>
              <button class="btn btn-primary" type="submit">
                <i class="bi bi-arrow-right-circle"></i> Consultar
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <!-- Nueva solicitud -->
    <div class="col-md-7">
      <div class="card shadow-sm h-100">
        <div class="card-header bg-success text-white">
          <i class="bi bi-plus-circle"></i> Registrar nueva solicitud
        </div>
        <div class="card-body">
          <p class="text-muted">Seleccione el tipo de solicitud:</p>
          <div class="row g-2">
            <c:forEach var="tipo" items="${['TRÁMITE','CONSULTA','PAGO','RECLAMO']}">
              <div class="col-6">
                <a href="${pageContext.request.contextPath}/views/registrar_solicitud.jsp?tipo=${tipo}"
                   class="card card-tipo text-center p-3 text-decoration-none border-success">
                  <i class="bi bi-file-earmark-text fs-3 text-success"></i>
                  <div class="mt-1 fw-semibold text-dark">${tipo}</div>
                </a>
              </div>
            </c:forEach>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Encuesta rápida -->
  <div class="card mt-4 shadow-sm">
    <div class="card-header bg-warning text-dark">
      <i class="bi bi-star"></i> Calificar atención recibida
    </div>
    <div class="card-body">
      <form action="${pageContext.request.contextPath}/encuesta/form" method="get" class="row g-2 align-items-end">
        <div class="col-md-6">
          <label class="form-label">Código de seguimiento de tu solicitud</label>
          <input type="text" name="codigo" class="form-control" placeholder="SAC-YYYYMMDD-XXXX" required>
        </div>
        <div class="col-md-3">
          <button class="btn btn-warning w-100" type="submit">
            <i class="bi bi-emoji-smile"></i> Ir a encuesta
          </button>
        </div>
      </form>
    </div>
  </div>

</div>

<footer class="text-center text-muted mt-5 py-3 border-top">
  <small>&copy; 2024 Municipalidad Distrital de San Agustín de Cajas &mdash; SAC v1.0</small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
