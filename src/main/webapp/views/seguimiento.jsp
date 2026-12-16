<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Seguimiento de Solicitud</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
  <style>
    * { font-family: 'Inter', sans-serif; }
    h1,h2,h3,h4,h5,h6,.fw-bold { font-family: 'Poppins', sans-serif; }

    /* Fondo degradado según estado */
    body { margin:0; min-height:100vh; }

    body.st-PENDIENTE  { background: linear-gradient(135deg,#1a237e 0%,#283593 60%,#1565c0 100%); }
    body.st-EN_PROCESO { background: linear-gradient(135deg,#006064 0%,#00838f 60%,#0097a7 100%); }
    body.st-DERIVADO   { background: linear-gradient(135deg,#4a148c 0%,#6a1b9a 60%,#7b1fa2 100%); }
    body.st-RESUELTO   { background: linear-gradient(135deg,#1b5e20 0%,#2e7d32 60%,#388e3c 100%); }
    body.st-CERRADO    { background: linear-gradient(135deg,#212121 0%,#37474f 60%,#455a64 100%); }
    body               { background: linear-gradient(135deg,#1a237e,#283593); }

    /* Navbar */
    .navbar {
      background: rgba(0,0,0,.3) !important;
      backdrop-filter: blur(10px);
      border-bottom: 1px solid rgba(255,255,255,.1);
    }

    /* Hero código */
    .hero-code {
      text-align: center; padding: 48px 20px 0;
      animation: fadeDown .6s ease both;
    }
    .hero-code .label {
      color: rgba(255,255,255,.65); font-size: .82rem;
      text-transform: uppercase; letter-spacing: .1em; margin-bottom: 8px;
    }
    .codigo-badge {
      display: inline-block;
      background: rgba(255,255,255,.15);
      border: 2px solid rgba(255,255,255,.3);
      border-radius: 50px; padding: 10px 28px;
      color: #fff; font-family: 'Courier New', monospace;
      font-size: 1.3rem; font-weight: 700;
      letter-spacing: .05em;
      backdrop-filter: blur(8px);
    }
    .estado-hero {
      margin-top: 20px;
      display: inline-flex; align-items: center; gap: 10px;
      font-family: 'Poppins', sans-serif; font-size: 1.5rem; font-weight: 800;
      color: #fff; text-shadow: 0 2px 10px rgba(0,0,0,.3);
    }
    .estado-icon-wrap {
      width: 52px; height: 52px; border-radius: 50%;
      display: flex; align-items: center; justify-content: center;
      font-size: 1.5rem; background: rgba(255,255,255,.2);
      animation: pulse 2s ease-in-out infinite;
    }
    @keyframes pulse {
      0%,100% { box-shadow: 0 0 0 0 rgba(255,255,255,.4); }
      50%      { box-shadow: 0 0 0 12px rgba(255,255,255,0); }
    }

    /* Card principal */
    .main-card {
      background: rgba(255,255,255,.97);
      border-radius: 24px;
      box-shadow: 0 20px 60px rgba(0,0,0,.25);
      overflow: hidden;
      animation: fadeUp .6s .2s ease both;
      max-width: 800px; margin: 28px auto;
    }

    /* Info grid */
    .info-grid {
      display: grid; grid-template-columns: 1fr 1fr;
      gap: 0;
    }
    .info-item {
      padding: 16px 24px;
      border-bottom: 1px solid #f0f0f0;
      border-right: 1px solid #f0f0f0;
    }
    .info-item:nth-child(even) { border-right: none; }
    .info-item .lbl {
      font-size: .72rem; text-transform: uppercase;
      letter-spacing: .08em; color: #999; font-weight: 600; margin-bottom: 4px;
    }
    .info-item .val {
      font-size: .95rem; font-weight: 600; color: #222;
    }
    .info-item .val .sub {
      font-size: .78rem; color: #888; font-weight: 400; margin-top: 2px;
    }

    /* Tipo badge */
    .tipo-badge {
      display: inline-flex; align-items: center; gap: 6px;
      border-radius: 20px; padding: 4px 14px;
      font-size: .82rem; font-weight: 700;
    }

    /* Timeline */
    .timeline { padding: 24px 28px; }
    .timeline h6 {
      font-size: .9rem; font-weight: 700; color: #555;
      margin-bottom: 20px; display: flex; align-items: center; gap: 8px;
    }
    .tl-item {
      display: flex; gap: 16px; position: relative;
      padding-bottom: 24px;
      animation: fadeUp .4s ease both;
    }
    .tl-item:last-child { padding-bottom: 0; }
    .tl-item:not(:last-child)::before {
      content: ''; position: absolute;
      left: 19px; top: 40px; bottom: 0;
      width: 2px; background: #e8e8e8;
    }
    .tl-dot {
      width: 40px; height: 40px; border-radius: 50%; flex-shrink: 0;
      display: flex; align-items: center; justify-content: center;
      font-size: 1rem; position: relative; z-index: 1;
    }
    .tl-dot.PENDIENTE  { background: #fff3cd; color: #856404; border: 2px solid #ffc107; }
    .tl-dot.EN_PROCESO { background: #cff4fc; color: #055160; border: 2px solid #0dcaf0; }
    .tl-dot.DERIVADO   { background: #cfe2ff; color: #084298; border: 2px solid #0d6efd; }
    .tl-dot.RESUELTO   { background: #d1e7dd; color: #0a3622; border: 2px solid #198754; }
    .tl-dot.CERRADO    { background: #e2e3e5; color: #41464b; border: 2px solid #6c757d; }
    .tl-content {
      flex: 1; background: #f8f9fa; border-radius: 14px; padding: 12px 16px;
      border-left: 3px solid #e8e8e8;
    }
    .tl-content.PENDIENTE  { border-color: #ffc107; background: #fffdf0; }
    .tl-content.EN_PROCESO { border-color: #0dcaf0; background: #f0fbff; }
    .tl-content.DERIVADO   { border-color: #0d6efd; background: #f0f4ff; }
    .tl-content.RESUELTO   { border-color: #198754; background: #f0fff4; }
    .tl-content.CERRADO    { border-color: #6c757d; background: #f8f8f8; }
    .tl-estado {
      font-size: .72rem; font-weight: 800; text-transform: uppercase;
      letter-spacing: .06em; margin-bottom: 4px;
    }
    .tl-obs { font-size: .9rem; color: #333; font-weight: 500; }
    .tl-fecha { font-size: .72rem; color: #aaa; margin-top: 4px; }

    /* Encuesta banner */
    .encuesta-banner {
      margin: 0 24px 24px;
      background: linear-gradient(135deg,#f57f17,#f9a825);
      border-radius: 16px; padding: 18px 22px;
      display: flex; align-items: center; justify-content: space-between; gap:12px;
      flex-wrap: wrap;
    }
    .encuesta-banner .enc-txt { color: #fff; font-weight: 700; font-size: .95rem; }
    .encuesta-banner .enc-sub { color: rgba(255,255,255,.8); font-size: .8rem; }
    .btn-encuesta {
      background: #fff; color: #f57f17; border: none;
      border-radius: 20px; padding: 8px 20px; font-weight: 700;
      font-size: .88rem; text-decoration: none; white-space: nowrap;
      transition: .2s;
    }
    .btn-encuesta:hover { background: #fff8e1; color: #e65100; }

    /* Footer card */
    .card-footer-sac {
      padding: 16px 24px;
      border-top: 1px solid #f0f0f0;
      display: flex; justify-content: space-between; align-items: center;
      background: #fafafa;
    }
    .btn-volver {
      display: inline-flex; align-items: center; gap: 8px;
      background: transparent; border: 2px solid rgba(255,255,255,.4);
      color: #fff; border-radius: 20px; padding: 8px 20px;
      font-weight: 600; text-decoration: none; transition: .2s;
    }
    .btn-volver:hover { background: rgba(255,255,255,.15); color: #fff; }

    /* Alerta nuevo */
    .nuevo-banner {
      background: linear-gradient(135deg,#00c853,#00e676);
      border-radius: 16px; padding: 16px 22px; color: #fff;
      display: flex; align-items: center; gap: 14px; margin-bottom: 20px;
      animation: fadeDown .5s ease both;
    }
    .nuevo-banner .nb-icon { font-size: 2.2rem; }
    .nuevo-banner .nb-title { font-weight: 800; font-size: 1rem; }
    .nuevo-banner .nb-code  { font-family:'Courier New',monospace; font-size: 1.1rem; letter-spacing:.05em; }

    /* Animaciones */
    @keyframes fadeDown { from{opacity:0;transform:translateY(-20px)} to{opacity:1;transform:translateY(0)} }
    @keyframes fadeUp   { from{opacity:0;transform:translateY(20px)}  to{opacity:1;transform:translateY(0)} }

    @media(max-width:600px) {
      .info-grid { grid-template-columns: 1fr; }
      .info-item { border-right: none; }
    }
  </style>
</head>
<body id="page-body" class="st-${solicitud.estado}">

<nav class="navbar navbar-dark">
  <div class="container">
    <a class="navbar-brand fw-bold d-flex align-items-center gap-2"
       href="${pageContext.request.contextPath}/index.jsp">
      <i class="bi bi-building fs-5"></i>
      <span>SAC — San Agustín de Cajas</span>
    </a>
    <a href="${pageContext.request.contextPath}/index.jsp" class="btn-volver">
      <i class="bi bi-house"></i> Inicio
    </a>
  </div>
</nav>

<!-- HERO CÓDIGO + ESTADO -->
<div class="hero-code">
  <div class="label"><i class="bi bi-upc-scan me-1"></i>Código de seguimiento</div>
  <div class="codigo-badge">${solicitud.codigoSeguimiento}</div>
  <div class="mt-3">
    <c:choose>
      <c:when test="${solicitud.estado == 'PENDIENTE'}">
        <div class="estado-hero">
          <div class="estado-icon-wrap">⏳</div> PENDIENTE
        </div>
      </c:when>
      <c:when test="${solicitud.estado == 'EN_PROCESO'}">
        <div class="estado-hero">
          <div class="estado-icon-wrap">⚙️</div> EN PROCESO
        </div>
      </c:when>
      <c:when test="${solicitud.estado == 'DERIVADO'}">
        <div class="estado-hero">
          <div class="estado-icon-wrap">↗️</div> DERIVADO
        </div>
      </c:when>
      <c:when test="${solicitud.estado == 'RESUELTO'}">
        <div class="estado-hero">
          <div class="estado-icon-wrap">✅</div> RESUELTO
        </div>
      </c:when>
      <c:otherwise>
        <div class="estado-hero">
          <div class="estado-icon-wrap">🔒</div> CERRADO
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<div class="container pb-5" style="max-width:860px">

  <!-- BANNER NUEVO -->
  <c:if test="${nuevo == 'true'}">
    <div class="nuevo-banner mt-4">
      <div class="nb-icon">🎉</div>
      <div>
        <div class="nb-title">¡Solicitud registrada con éxito!</div>
        <div class="nb-code">${solicitud.codigoSeguimiento}</div>
        <div style="font-size:.8rem;opacity:.85;margin-top:2px">
          Guarda este código para consultar el estado de tu solicitud.
        </div>
      </div>
    </div>
  </c:if>

  <!-- CARD PRINCIPAL -->
  <div class="main-card">

    <!-- INFO GRID -->
    <div class="info-grid">
      <div class="info-item">
        <div class="lbl">Tipo de solicitud</div>
        <div class="val">
          <c:choose>
            <c:when test="${solicitud.tipo == 'TRAMITE'}">
              <span class="tipo-badge" style="background:#e3f2fd;color:#0d47a1">📋 Trámite</span>
            </c:when>
            <c:when test="${solicitud.tipo == 'CONSULTA'}">
              <span class="tipo-badge" style="background:#e0f2f1;color:#004d40">💬 Consulta</span>
            </c:when>
            <c:when test="${solicitud.tipo == 'PAGO'}">
              <span class="tipo-badge" style="background:#e8f5e9;color:#1b5e20">💳 Pago</span>
            </c:when>
            <c:otherwise>
              <span class="tipo-badge" style="background:#ffebee;color:#b71c1c">⚠️ Reclamo</span>
            </c:otherwise>
          </c:choose>
        </div>
      </div>

      <div class="info-item">
        <div class="lbl">Estado actual</div>
        <div class="val">
          <c:choose>
            <c:when test="${solicitud.estado == 'PENDIENTE'}">
              <span style="color:#856404;font-weight:700">⏳ Pendiente de atención</span>
            </c:when>
            <c:when test="${solicitud.estado == 'EN_PROCESO'}">
              <span style="color:#055160;font-weight:700">⚙️ En proceso</span>
            </c:when>
            <c:when test="${solicitud.estado == 'DERIVADO'}">
              <span style="color:#084298;font-weight:700">↗️ Derivado a área</span>
            </c:when>
            <c:when test="${solicitud.estado == 'RESUELTO'}">
              <span style="color:#0a3622;font-weight:700">✅ Resuelto</span>
            </c:when>
            <c:otherwise>
              <span style="color:#41464b;font-weight:700">🔒 Cerrado</span>
            </c:otherwise>
          </c:choose>
        </div>
      </div>

      <div class="info-item">
        <div class="lbl">Asunto</div>
        <div class="val">${solicitud.asunto}</div>
      </div>

      <div class="info-item">
        <div class="lbl">Ciudadano</div>
        <div class="val">
          ${solicitud.ciudadanoNombre}
          <div class="sub">DNI: ${solicitud.ciudadanoDni}
            <c:if test="${not empty solicitud.ciudadanoTelefono}">
              &nbsp;·&nbsp; <i class="bi bi-telephone"></i> ${solicitud.ciudadanoTelefono}
            </c:if>
          </div>
        </div>
      </div>

      <div class="info-item">
        <div class="lbl">Fecha de registro</div>
        <div class="val">
          <fmt:formatDate value="${solicitud.fechaRegistro}" pattern="dd/MM/yyyy"/>
          <div class="sub"><fmt:formatDate value="${solicitud.fechaRegistro}" pattern="HH:mm"/></div>
        </div>
      </div>

      <div class="info-item">
        <div class="lbl">Última actualización</div>
        <div class="val">
          <fmt:formatDate value="${solicitud.fechaActualizacion}" pattern="dd/MM/yyyy"/>
          <div class="sub"><fmt:formatDate value="${solicitud.fechaActualizacion}" pattern="HH:mm"/></div>
        </div>
      </div>

      <c:if test="${not empty solicitud.areaDerivaion}">
        <div class="info-item" style="grid-column:1/-1">
          <div class="lbl">Área asignada</div>
          <div class="val"><i class="bi bi-building me-1 text-primary"></i>${solicitud.areaDerivaion}
            <c:if test="${not empty solicitud.personalAsignadoNombre}">
              <span class="ms-2 text-muted small">— ${solicitud.personalAsignadoNombre}</span>
            </c:if>
          </div>
        </div>
      </c:if>
    </div>

    <!-- TIMELINE -->
    <div class="timeline">
      <h6><i class="bi bi-clock-history text-primary me-1"></i>Historial de seguimiento</h6>
      <c:forEach var="h" items="${solicitud.historial}" varStatus="st">
        <div class="tl-item" style="animation-delay:${st.index * 0.1}s">
          <div class="tl-dot ${h.estado}">
            <c:choose>
              <c:when test="${h.estado == 'PENDIENTE'}">⏳</c:when>
              <c:when test="${h.estado == 'EN_PROCESO'}">⚙️</c:when>
              <c:when test="${h.estado == 'DERIVADO'}">↗️</c:when>
              <c:when test="${h.estado == 'RESUELTO'}">✅</c:when>
              <c:otherwise>🔒</c:otherwise>
            </c:choose>
          </div>
          <div class="tl-content ${h.estado}">
            <div class="tl-estado
              <c:choose>
                <c:when test="${h.estado == 'PENDIENTE'}">text-warning</c:when>
                <c:when test="${h.estado == 'EN_PROCESO'}">text-info</c:when>
                <c:when test="${h.estado == 'DERIVADO'}">text-primary</c:when>
                <c:when test="${h.estado == 'RESUELTO'}">text-success</c:when>
                <c:otherwise>text-secondary</c:otherwise>
              </c:choose>
            ">${h.estado}</div>
            <div class="tl-obs">${h.observacion}</div>
            <div class="tl-fecha">
              <i class="bi bi-clock me-1"></i>
              <fmt:formatDate value="${h.fecha}" pattern="dd/MM/yyyy HH:mm"/>
            </div>
          </div>
        </div>
      </c:forEach>
    </div>

    <!-- BANNER ENCUESTA -->
    <c:if test="${solicitud.estado == 'RESUELTO' && !solicitud.encuestaCompletada}">
      <div class="encuesta-banner">
        <div>
          <div class="enc-txt">⭐ ¡Tu solicitud fue resuelta!</div>
          <div class="enc-sub">Cuéntanos cómo fue tu experiencia. Solo toma 1 minuto.</div>
        </div>
        <a href="${pageContext.request.contextPath}/encuesta/form?codigo=${solicitud.codigoSeguimiento}"
           class="btn-encuesta">
          Completar encuesta →
        </a>
      </div>
    </c:if>

    <!-- FOOTER -->
    <div class="card-footer-sac">
      <span class="text-muted small">
        <i class="bi bi-shield-check text-success me-1"></i>
        Información oficial — SAC Municipalidad San Agustín de Cajas
      </span>
      <a href="${pageContext.request.contextPath}/index.jsp"
         class="btn btn-sm btn-outline-secondary rounded-pill px-3">
        <i class="bi bi-arrow-left me-1"></i> Volver al inicio
      </a>
    </div>

  </div><!-- /main-card -->
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
