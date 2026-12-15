<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Panel Personal</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-secondary">
  <div class="container-fluid">
    <span class="navbar-brand fw-bold">
      <i class="bi bi-headset"></i> SAC — Personal de Atención
    </span>
    <div class="d-flex align-items-center gap-3">
      <span class="text-light">
        <i class="bi bi-person-circle"></i> ${sessionScope.usuario.nombreCompleto}
      </span>
      <a href="${pageContext.request.contextPath}/solicitud/mis" class="btn btn-outline-light btn-sm">
        <i class="bi bi-inbox"></i> Mis solicitudes
      </a>
      <a href="${pageContext.request.contextPath}/solicitud/listar" class="btn btn-outline-light btn-sm">
        <i class="bi bi-list-ul"></i> Todas
      </a>
      <a href="${pageContext.request.contextPath}/auth/logout" class="btn btn-outline-light btn-sm">
        <i class="bi bi-box-arrow-right"></i> Salir
      </a>
    </div>
  </div>
</nav>

<div class="container-fluid mt-3 px-4">

  <c:if test="${not empty param.msg}">
    <div class="alert alert-success alert-dismissible fade show">
      <i class="bi bi-check-circle"></i> Operación realizada correctamente.
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <h5 class="mb-3">
    <i class="bi bi-clipboard2-check"></i>
    <c:choose>
      <c:when test="${not empty solicitudes}">
        Solicitudes (${solicitudes.size()})
      </c:when>
      <c:otherwise>Solicitudes</c:otherwise>
    </c:choose>
  </h5>

  <div class="table-responsive">
    <table class="table table-hover table-bordered align-middle bg-white shadow-sm">
      <thead class="table-secondary">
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
              No tienes solicitudes asignadas aún.
            </td></tr>
          </c:when>
          <c:otherwise>
            <c:forEach var="s" items="${solicitudes}">
              <tr>
                <td><code>${s.codigoSeguimiento}</code></td>
                <td><span class="badge bg-secondary">${s.tipo}</span></td>
                <td>${s.asunto}</td>
                <td>${s.ciudadanoNombre}</td>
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
                <td><fmt:formatDate value="${s.fechaRegistro}" pattern="dd/MM/yyyy HH:mm"/></td>
                <td>
                  <a href="${pageContext.request.contextPath}/solicitud/detalle?id=${s.id}"
                     class="btn btn-sm btn-primary">
                    <i class="bi bi-eye"></i> Ver / Atender
                  </a>
                </td>
              </tr>
            </c:forEach>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
