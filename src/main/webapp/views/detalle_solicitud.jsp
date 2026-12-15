<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Detalle de Solicitud</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand" href="javascript:history.back()">
      <i class="bi bi-arrow-left"></i> Volver
    </a>
    <span class="text-light">SAC — Detalle de Solicitud</span>
  </div>
</nav>

<div class="container mt-4" style="max-width:850px">

  <!-- Info principal -->
  <div class="card shadow-sm mb-3">
    <div class="card-header bg-dark text-white d-flex justify-content-between">
      <span><i class="bi bi-file-text"></i> ${solicitud.codigoSeguimiento}</span>
      <span class="badge bg-warning text-dark fs-6">${solicitud.estado}</span>
    </div>
    <div class="card-body">
      <div class="row g-2">
        <div class="col-md-6">
          <strong>Tipo:</strong> ${solicitud.tipo}<br>
          <strong>Asunto:</strong> ${solicitud.asunto}<br>
          <strong>Descripción:</strong><br>
          <p class="text-muted">${solicitud.descripcion}</p>
        </div>
        <div class="col-md-6">
          <strong>Ciudadano:</strong> ${solicitud.ciudadanoNombre}<br>
          <strong>DNI:</strong> ${solicitud.ciudadanoDni}<br>
          <strong>Correo:</strong> ${solicitud.ciudadanoCorreo}<br>
          <strong>Teléfono:</strong> ${solicitud.ciudadanoTelefono}<br>
          <strong>Fecha registro:</strong>
          <fmt:formatDate value="${solicitud.fechaRegistro}" pattern="dd/MM/yyyy HH:mm"/>
        </div>
      </div>
    </div>
  </div>

  <div class="row g-3">

    <!-- Cambiar estado -->
    <div class="col-md-6">
      <div class="card shadow-sm h-100">
        <div class="card-header bg-info text-dark">
          <i class="bi bi-pencil-square"></i> Cambiar estado
        </div>
        <div class="card-body">
          <form action="${pageContext.request.contextPath}/solicitud/cambiarEstado" method="post">
            <input type="hidden" name="id" value="${solicitud.id}">
            <div class="mb-2">
              <label class="form-label">Nuevo estado</label>
              <select name="estado" class="form-select" required>
                <option value="EN_PROCESO">EN PROCESO</option>
                <option value="RESUELTO">RESUELTO</option>
                <option value="CERRADO">CERRADO</option>
              </select>
            </div>
            <div class="mb-3">
              <label class="form-label">Observación</label>
              <textarea name="observacion" class="form-control" rows="3" required maxlength="500"></textarea>
            </div>
            <button type="submit" class="btn btn-info text-dark w-100">
              <i class="bi bi-check2-circle"></i> Actualizar estado
            </button>
          </form>
        </div>
      </div>
    </div>

    <!-- Derivar -->
    <div class="col-md-6">
      <div class="card shadow-sm h-100">
        <div class="card-header bg-primary text-white">
          <i class="bi bi-arrow-right-circle"></i> Derivar solicitud
        </div>
        <div class="card-body">
          <form action="${pageContext.request.contextPath}/solicitud/derivar" method="post">
            <input type="hidden" name="id" value="${solicitud.id}">
            <div class="mb-2">
              <label class="form-label">Área de destino</label>
              <select name="area" class="form-select" required>
                <option value="">-- Seleccione --</option>
                <option>Administración</option>
                <option>Obras Públicas</option>
                <option>Rentas y Tributos</option>
                <option>Registro Civil</option>
                <option>Desarrollo Social</option>
                <option>Medio Ambiente</option>
                <option>Serenazgo</option>
              </select>
            </div>
            <div class="mb-2">
              <label class="form-label">Asignar a personal</label>
              <select name="personalId" class="form-select">
                <option value="">-- Sin asignar --</option>
                <c:forEach var="p" items="${listaPersonal}">
                  <option value="${p.id}">${p.nombreCompleto}</option>
                </c:forEach>
              </select>
            </div>
            <div class="mb-3">
              <label class="form-label">Observación</label>
              <textarea name="observacion" class="form-control" rows="3" maxlength="500"></textarea>
            </div>
            <button type="submit" class="btn btn-primary w-100">
              <i class="bi bi-send"></i> Derivar
            </button>
          </form>
        </div>
      </div>
    </div>
  </div>

  <!-- Historial -->
  <div class="card shadow-sm mt-3">
    <div class="card-header bg-secondary text-white">
      <i class="bi bi-clock-history"></i> Historial
    </div>
    <ul class="list-group list-group-flush">
      <c:forEach var="h" items="${solicitud.historial}">
        <li class="list-group-item d-flex justify-content-between align-items-start">
          <div>
            <span class="badge bg-dark">${h.estado}</span>
            <span class="ms-2">${h.observacion}</span>
          </div>
          <small class="text-muted text-nowrap ms-3">
            <fmt:formatDate value="${h.fecha}" pattern="dd/MM/yyyy HH:mm"/>
          </small>
        </li>
      </c:forEach>
    </ul>
  </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
