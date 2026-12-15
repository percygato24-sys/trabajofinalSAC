<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Registrar Solicitud</title>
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

<div class="container mt-4" style="max-width:700px">
  <div class="card shadow-sm">
    <div class="card-header bg-success text-white">
      <i class="bi bi-file-earmark-plus"></i> Registrar Nueva Solicitud
    </div>
    <div class="card-body">

      <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
      </c:if>

      <form action="${pageContext.request.contextPath}/solicitud/registrar" method="post">

        <h6 class="text-muted mb-3">Datos del ciudadano</h6>
        <div class="row g-3 mb-3">
          <div class="col-md-6">
            <label class="form-label">Nombre completo *</label>
            <input type="text" name="ciudadanoNombre" class="form-control" required maxlength="100">
          </div>
          <div class="col-md-6">
            <label class="form-label">DNI *</label>
            <input type="text" name="ciudadanoDni" class="form-control" required
                   pattern="\d{8}" maxlength="8" placeholder="8 dígitos">
          </div>
          <div class="col-md-6">
            <label class="form-label">Correo electrónico</label>
            <input type="email" name="ciudadanoCorreo" class="form-control" maxlength="100">
          </div>
          <div class="col-md-6">
            <label class="form-label">Teléfono</label>
            <input type="text" name="ciudadanoTelefono" class="form-control" maxlength="15">
          </div>
        </div>

        <h6 class="text-muted mb-3">Datos de la solicitud</h6>
        <div class="mb-3">
          <label class="form-label">Tipo de solicitud *</label>
          <select name="tipo" class="form-select" required>
            <option value="">-- Seleccione --</option>
            <option value="TRAMITE"  ${param.tipo == 'TRÁMITE'  ? 'selected' : ''}>Trámite</option>
            <option value="CONSULTA" ${param.tipo == 'CONSULTA' ? 'selected' : ''}>Consulta</option>
            <option value="PAGO"     ${param.tipo == 'PAGO'     ? 'selected' : ''}>Pago</option>
            <option value="RECLAMO"  ${param.tipo == 'RECLAMO'  ? 'selected' : ''}>Reclamo</option>
          </select>
        </div>
        <div class="mb-3">
          <label class="form-label">Asunto *</label>
          <input type="text" name="asunto" class="form-control" required maxlength="200"
                 placeholder="Resumen breve de la solicitud">
        </div>
        <div class="mb-3">
          <label class="form-label">Descripción detallada *</label>
          <textarea name="descripcion" class="form-control" rows="4" required maxlength="2000"
                    placeholder="Describa su solicitud con el mayor detalle posible..."></textarea>
        </div>

        <div class="d-flex gap-2">
          <button type="submit" class="btn btn-success">
            <i class="bi bi-send"></i> Enviar solicitud
          </button>
          <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-secondary">
            <i class="bi bi-x-circle"></i> Cancelar
          </a>
        </div>
      </form>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
