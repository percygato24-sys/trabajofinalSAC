<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Panel Administrador</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">

<!-- NAVBAR -->
<nav class="navbar navbar-dark bg-dark">
  <div class="container-fluid">
    <span class="navbar-brand fw-bold">
      <i class="bi bi-building"></i> SAC — Panel Administrador
    </span>
    <div class="d-flex align-items-center gap-3">
      <span class="text-light">
        <i class="bi bi-person-badge"></i> ${sessionScope.usuario.nombreCompleto}
      </span>
      <a href="${pageContext.request.contextPath}/reporte/ver" class="btn btn-outline-info btn-sm">
        <i class="bi bi-bar-chart"></i> Reportes
      </a>
      <a href="${pageContext.request.contextPath}/auth/logout" class="btn btn-outline-light btn-sm">
        <i class="bi bi-box-arrow-right"></i> Salir
      </a>
    </div>
  </div>
</nav>

<div class="container-fluid mt-3 px-4">

  <!-- Alertas -->
  <c:if test="${not empty param.msg}">
    <div class="alert alert-success alert-dismissible fade show">
      <i class="bi bi-check-circle"></i>
      <c:choose>
        <c:when test="${param.msg == 'EstadoActualizado'}">Estado actualizado correctamente.</c:when>
        <c:when test="${param.msg == 'Derivado'}">Solicitud derivada correctamente.</c:when>
        <c:when test="${param.msg == 'PersonalCreado'}">Personal registrado correctamente.</c:when>
        <c:otherwise>Operación realizada.</c:otherwise>
      </c:choose>
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <!-- Tabs -->
  <ul class="nav nav-tabs mb-3" id="adminTabs">
    <li class="nav-item">
      <a class="nav-link active" data-bs-toggle="tab" href="#tabSolicitudes">
        <i class="bi bi-list-ul"></i> Solicitudes
      </a>
    </li>
    <li class="nav-item">
      <a class="nav-link" data-bs-toggle="tab" href="#tabPersonal">
        <i class="bi bi-person-plus"></i> Registrar Personal
      </a>
    </li>
  </ul>

  <div class="tab-content">

    <!-- TAB: Solicitudes -->
    <div class="tab-pane fade show active" id="tabSolicitudes">

      <!-- Filtro rápido -->
      <div class="d-flex gap-2 mb-3 flex-wrap">
        <a href="${pageContext.request.contextPath}/solicitud/listar"
           class="btn btn-sm btn-outline-dark">Todas</a>
        <c:forEach var="est" items="${['PENDIENTE','EN_PROCESO','DERIVADO','RESUELTO','CERRADO']}">
          <a href="${pageContext.request.contextPath}/solicitud/listar?estado=${est}"
             class="btn btn-sm btn-outline-secondary">${est}</a>
        </c:forEach>
      </div>

      <div class="table-responsive">
        <table class="table table-hover table-bordered align-middle bg-white shadow-sm">
          <thead class="table-dark">
            <tr>
              <th>Código</th>
              <th>Tipo</th>
              <th>Asunto</th>
              <th>Ciudadano</th>
              <th>Estado</th>
              <th>Fecha</th>
              <th>Acciones</th>
            </tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${empty solicitudes}">
                <tr><td colspan="7" class="text-center text-muted py-4">
                  No hay solicitudes registradas.
                </td></tr>
              </c:when>
              <c:otherwise>
                <c:forEach var="s" items="${solicitudes}">
                  <tr>
                    <td><code>${s.codigoSeguimiento}</code></td>
                    <td>
                      <span class="badge bg-secondary">${s.tipo}</span>
                    </td>
                    <td>${s.asunto}</td>
                    <td>${s.ciudadanoNombre}<br><small class="text-muted">${s.ciudadanoDni}</small></td>
                    <td>
                      <c:choose>
                        <c:when test="${s.estado == 'PENDIENTE'}">
                          <span class="badge bg-warning text-dark">${s.estado}</span>
                        </c:when>
                        <c:when test="${s.estado == 'EN_PROCESO'}">
                          <span class="badge bg-info text-dark">${s.estado}</span>
                        </c:when>
                        <c:when test="${s.estado == 'DERIVADO'}">
                          <span class="badge bg-primary">${s.estado}</span>
                        </c:when>
                        <c:when test="${s.estado == 'RESUELTO'}">
                          <span class="badge bg-success">${s.estado}</span>
                        </c:when>
                        <c:otherwise>
                          <span class="badge bg-secondary">${s.estado}</span>
                        </c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <fmt:formatDate value="${s.fechaRegistro}" pattern="dd/MM/yyyy HH:mm"/>
                    </td>
                    <td>
                      <a href="${pageContext.request.contextPath}/solicitud/detalle?id=${s.id}"
                         class="btn btn-sm btn-primary">
                        <i class="bi bi-eye"></i> Ver
                      </a>
                    </td>
                  </tr>
                </c:forEach>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
      </div>
    </div><!-- /tabSolicitudes -->

    <!-- TAB: Registrar Personal -->
    <div class="tab-pane fade" id="tabPersonal">
      <div class="card shadow-sm" style="max-width:550px">
        <div class="card-header bg-secondary text-white">
          <i class="bi bi-person-plus-fill"></i> Nuevo usuario de personal
        </div>
        <div class="card-body">
          <form action="${pageContext.request.contextPath}/auth/registro" method="post">
            <div class="mb-2">
              <label class="form-label">Nombre</label>
              <input type="text" name="nombre" class="form-control" required maxlength="80">
            </div>
            <div class="mb-2">
              <label class="form-label">Apellido</label>
              <input type="text" name="apellido" class="form-control" required maxlength="80">
            </div>
            <div class="mb-2">
              <label class="form-label">DNI</label>
              <input type="text" name="dni" class="form-control" required pattern="\d{8}" maxlength="8">
            </div>
            <div class="mb-2">
              <label class="form-label">Correo</label>
              <input type="email" name="correo" class="form-control" required maxlength="100">
            </div>
            <div class="mb-2">
              <label class="form-label">Teléfono</label>
              <input type="text" name="telefono" class="form-control" maxlength="15">
            </div>
            <div class="mb-3">
              <label class="form-label">Contraseña inicial</label>
              <input type="password" name="password" class="form-control" required minlength="6">
            </div>
            <button type="submit" class="btn btn-secondary">
              <i class="bi bi-person-check"></i> Registrar personal
            </button>
          </form>
        </div>
      </div>
    </div><!-- /tabPersonal -->

  </div><!-- /tab-content -->
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // Inicializar tabla al cargar
  const tab = new URLSearchParams(location.search).get('tab');
  if (tab === 'personal') {
    document.querySelector('[href="#tabPersonal"]').click();
  }
</script>
</body>
</html>
