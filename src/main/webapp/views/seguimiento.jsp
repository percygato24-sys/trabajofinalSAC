<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Estado de Solicitud</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/index.jsp">
      <i class="bi bi-building"></i> SAC - San Agustín de Cajas
    </a>
  </div>
</nav>

<div class="container mt-4" style="max-width:750px">

  <c:if test="${nuevo == 'true'}">
    <div class="alert alert-success alert-dismissible fade show">
      <i class="bi bi-check-circle-fill"></i>
      <strong>¡Solicitud registrada con éxito!</strong>
      Guarda tu código de seguimiento:
      <span class="badge bg-dark fs-6">${solicitud.codigoSeguimiento}</span>
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <div class="card shadow-sm">
    <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
      <span><i class="bi bi-clipboard-check"></i> Estado de la solicitud</span>
      <span class="badge bg-light text-dark fs-6">${solicitud.codigoSeguimiento}</span>
    </div>
    <div class="card-body">

      <!-- Badge de estado -->
      <div class="text-center mb-3">
        <c:choose>
          <c:when test="${solicitud.estado == 'PENDIENTE'}">
            <span class="badge bg-warning text-dark fs-5 p-2">
              <i class="bi bi-hourglass-split"></i> PENDIENTE
            </span>
          </c:when>
          <c:when test="${solicitud.estado == 'EN_PROCESO'}">
            <span class="badge bg-info text-dark fs-5 p-2">
              <i class="bi bi-gear-fill"></i> EN PROCESO
            </span>
          </c:when>
          <c:when test="${solicitud.estado == 'DERIVADO'}">
            <span class="badge bg-primary fs-5 p-2">
              <i class="bi bi-arrow-right-circle"></i> DERIVADO
            </span>
          </c:when>
          <c:when test="${solicitud.estado == 'RESUELTO'}">
            <span class="badge bg-success fs-5 p-2">
              <i class="bi bi-check-circle"></i> RESUELTO
            </span>
          </c:when>
          <c:otherwise>
            <span class="badge bg-secondary fs-5 p-2">
              <i class="bi bi-lock"></i> CERRADO
            </span>
          </c:otherwise>
        </c:choose>
      </div>

      <!-- Datos -->
      <table class="table table-sm table-bordered">
        <tr><th width="35%">Tipo</th><td>${solicitud.tipo}</td></tr>
        <tr><th>Asunto</th><td>${solicitud.asunto}</td></tr>
        <tr><th>Ciudadano</th><td>${solicitud.ciudadanoNombre} — DNI: ${solicitud.ciudadanoDni}</td></tr>
        <tr><th>Fecha registro</th>
          <td><fmt:formatDate value="${solicitud.fechaRegistro}" pattern="dd/MM/yyyy HH:mm"/></td></tr>
        <tr><th>Última actualización</th>
          <td><fmt:formatDate value="${solicitud.fechaActualizacion}" pattern="dd/MM/yyyy HH:mm"/></td></tr>
        <c:if test="${not empty solicitud.areaDerivaion}">
          <tr><th>Área asignada</th><td>${solicitud.areaDerivaion}</td></tr>
        </c:if>
      </table>

      <!-- Historial -->
      <h6 class="mt-3"><i class="bi bi-clock-history"></i> Historial de seguimiento</h6>
      <ul class="list-group list-group-flush">
        <c:forEach var="h" items="${solicitud.historial}" varStatus="st">
          <li class="list-group-item d-flex justify-content-between align-items-start">
            <div>
              <span class="badge bg-secondary">${h.estado}</span>
              <span class="ms-2">${h.observacion}</span>
            </div>
            <small class="text-muted">
              <fmt:formatDate value="${h.fecha}" pattern="dd/MM/yyyy HH:mm"/>
            </small>
          </li>
        </c:forEach>
      </ul>

      <!-- Encuesta si está resuelto -->
      <c:if test="${solicitud.estado == 'RESUELTO' && !solicitud.encuestaCompletada}">
        <div class="alert alert-warning mt-3">
          <i class="bi bi-star"></i> Tu solicitud está resuelta.
          <a href="${pageContext.request.contextPath}/encuesta/form?codigo=${solicitud.codigoSeguimiento}"
             class="btn btn-sm btn-warning ms-2">
            Completar encuesta de satisfacción
          </a>
        </div>
      </c:if>

    </div>
    <div class="card-footer">
      <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-secondary btn-sm">
        <i class="bi bi-arrow-left"></i> Volver al inicio
      </a>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
