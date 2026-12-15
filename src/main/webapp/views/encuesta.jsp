<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Encuesta de Satisfacción</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <style>
    .stars { font-size: 1.8rem; color: #ffc107; }
    .star-radio { display: none; }
    .star-label { cursor: pointer; transition: transform .1s; }
    .star-radio:checked ~ .star-label { color: #ff9800; }
    .star-label:hover { transform: scale(1.2); }
  </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/index.jsp">
      <i class="bi bi-building"></i> SAC - San Agustín de Cajas
    </a>
  </div>
</nav>

<div class="container mt-4" style="max-width:650px">
  <div class="card shadow-sm">
    <div class="card-header bg-warning text-dark">
      <i class="bi bi-star-fill"></i> Encuesta de Satisfacción
    </div>
    <div class="card-body">

      <p class="text-muted">
        <strong>Solicitud:</strong> ${solicitud.codigoSeguimiento} — ${solicitud.asunto}
      </p>
      <hr>

      <form action="${pageContext.request.contextPath}/encuesta/guardar" method="post">
        <input type="hidden" name="solicitudId" value="${solicitud.id}">
        <input type="hidden" name="codigoSeguimiento" value="${solicitud.codigoSeguimiento}">

        <!-- Calidad de atención -->
        <div class="mb-4">
          <label class="form-label fw-semibold">1. ¿Cómo calificas la calidad de atención recibida?</label>
          <div class="d-flex gap-1 stars">
            <c:forEach var="i" begin="1" end="5">
              <label class="star-label">
                <input class="star-radio" type="radio" name="puntajeAtencion" value="${i}" required>
                <i class="bi bi-star-fill"></i>
              </label>
            </c:forEach>
          </div>
        </div>

        <!-- Tiempo de respuesta -->
        <div class="mb-4">
          <label class="form-label fw-semibold">2. ¿El tiempo de respuesta fue el adecuado?</label>
          <div class="d-flex gap-1 stars">
            <c:forEach var="i" begin="1" end="5">
              <label class="star-label">
                <input class="star-radio" type="radio" name="puntajeTiempo" value="${i}" required>
                <i class="bi bi-star-fill"></i>
              </label>
            </c:forEach>
          </div>
        </div>

        <!-- Resolución -->
        <div class="mb-4">
          <label class="form-label fw-semibold">3. ¿Quedó satisfecho con la resolución de su solicitud?</label>
          <div class="d-flex gap-1 stars">
            <c:forEach var="i" begin="1" end="5">
              <label class="star-label">
                <input class="star-radio" type="radio" name="puntajeResolucion" value="${i}" required>
                <i class="bi bi-star-fill"></i>
              </label>
            </c:forEach>
          </div>
        </div>

        <!-- Comentarios -->
        <div class="mb-3">
          <label class="form-label fw-semibold">Comentarios adicionales (opcional)</label>
          <textarea name="comentario" class="form-control" rows="3"
                    placeholder="Comparta su experiencia..."></textarea>
        </div>

        <button type="submit" class="btn btn-warning">
          <i class="bi bi-send"></i> Enviar encuesta
        </button>
        <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-secondary ms-2">
          Cancelar
        </a>
      </form>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // Mejora visual: marcar estrellas hasta la clickeada
  document.querySelectorAll('.stars').forEach(group => {
    const labels = group.querySelectorAll('.star-label');
    labels.forEach((label, idx) => {
      label.addEventListener('click', () => {
        labels.forEach((l, i) => {
          l.querySelector('i').style.color = i <= idx ? '#ff9800' : '#ffc107';
        });
      });
    });
  });
</script>
</body>
</html>
