<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Reportes</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/views/dashboard_admin.jsp">
      <i class="bi bi-arrow-left"></i> Volver al panel
    </a>
    <span class="text-light fw-bold"><i class="bi bi-bar-chart-fill"></i> Reportes SAC</span>
  </div>
</nav>

<div class="container mt-4">

  <h4 class="mb-4 text-center">Resumen de Solicitudes — Municipalidad de San Agustín de Cajas</h4>

  <!-- Tarjetas de conteo -->
  <div class="row g-3 mb-4">
    <div class="col-6 col-md-2">
      <div class="card text-center bg-dark text-white shadow-sm">
        <div class="card-body py-3">
          <div class="fs-1 fw-bold">${total}</div>
          <div>Total</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-md-2">
      <div class="card text-center bg-warning text-dark shadow-sm">
        <div class="card-body py-3">
          <div class="fs-1 fw-bold">${pendientes}</div>
          <div>Pendientes</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-md-2">
      <div class="card text-center bg-info text-dark shadow-sm">
        <div class="card-body py-3">
          <div class="fs-1 fw-bold">${enProceso}</div>
          <div>En proceso</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-md-2">
      <div class="card text-center bg-primary text-white shadow-sm">
        <div class="card-body py-3">
          <div class="fs-1 fw-bold">${derivadas}</div>
          <div>Derivadas</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-md-2">
      <div class="card text-center bg-success text-white shadow-sm">
        <div class="card-body py-3">
          <div class="fs-1 fw-bold">${resueltas}</div>
          <div>Resueltas</div>
        </div>
      </div>
    </div>
    <div class="col-6 col-md-2">
      <div class="card text-center bg-secondary text-white shadow-sm">
        <div class="card-body py-3">
          <div class="fs-1 fw-bold">${cerradas}</div>
          <div>Cerradas</div>
        </div>
      </div>
    </div>
  </div>

  <!-- Métricas de tiempo y satisfacción -->
  <div class="row g-3">
    <div class="col-md-6">
      <div class="card shadow-sm">
        <div class="card-header bg-light">
          <i class="bi bi-clock"></i> Tiempo promedio de resolución
        </div>
        <div class="card-body text-center">
          <span class="display-4 fw-bold text-primary">${tiempoPromedio}</span>
          <span class="fs-5 text-muted"> horas</span>
          <p class="text-muted mt-2 mb-0">Promedio calculado sobre solicitudes resueltas.</p>
        </div>
      </div>
    </div>
    <div class="col-md-6">
      <div class="card shadow-sm">
        <div class="card-header bg-light">
          <i class="bi bi-emoji-smile"></i> Satisfacción ciudadana
        </div>
        <div class="card-body text-center">
          <span class="display-4 fw-bold text-warning">${satisfaccion}</span>
          <span class="fs-5 text-muted"> / 5.00</span>
          <p class="text-muted mt-2 mb-0">Promedio de encuestas de satisfacción recibidas.</p>
        </div>
      </div>
    </div>
  </div>

  <!-- Barra visual de estados -->
  <div class="card shadow-sm mt-4">
    <div class="card-header bg-light"><i class="bi bi-bar-chart"></i> Distribución de estados</div>
    <div class="card-body">
      <c:if test="${total > 0}">
        <div class="progress" style="height:30px">
          <div class="progress-bar bg-warning text-dark"
               style="width:${pendientes * 100 / total}%">
            ${pendientes} Pend.
          </div>
          <div class="progress-bar bg-info text-dark"
               style="width:${enProceso * 100 / total}%">
            ${enProceso} Proc.
          </div>
          <div class="progress-bar bg-primary"
               style="width:${derivadas * 100 / total}%">
            ${derivadas} Deriv.
          </div>
          <div class="progress-bar bg-success"
               style="width:${resueltas * 100 / total}%">
            ${resueltas} Res.
          </div>
          <div class="progress-bar bg-secondary"
               style="width:${cerradas * 100 / total}%">
            ${cerradas} Cerr.
          </div>
        </div>
      </c:if>
      <c:if test="${total == 0}">
        <p class="text-muted text-center">Sin datos aún.</p>
      </c:if>
    </div>
  </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
