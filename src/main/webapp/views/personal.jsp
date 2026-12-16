<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC — Panel de Atención</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
  <style>
    * { font-family: 'Inter', sans-serif; }
    h1,h2,h3,h4,h5,h6,.fw-bold { font-family: 'Poppins', sans-serif; }

    body { background: #f0f4f8; min-height: 100vh; }

    /* ── Navbar ── */
    .navbar {
      background: linear-gradient(135deg, #00695c, #00897b) !important;
      box-shadow: 0 4px 20px rgba(0,105,92,.35);
      padding: 10px 20px;
    }
    .navbar .brand-title { color:#fff; font-weight:800; font-size:1rem; font-family:'Poppins',sans-serif; }
    .navbar .brand-sub   { color:rgba(255,255,255,.7); font-size:.7rem; }

    /* ── Hero bienvenida ── */
    .hero-bar {
      background: linear-gradient(135deg, #004d40, #00695c);
      padding: 28px 32px; color: #fff;
      display: flex; align-items: center; justify-content: space-between;
      flex-wrap: wrap; gap: 16px;
    }
    .hero-bar .avatar {
      width: 56px; height: 56px; border-radius: 50%;
      background: rgba(255,255,255,.2);
      display: flex; align-items: center; justify-content: center;
      font-size: 1.6rem; flex-shrink: 0;
    }
    .hero-bar h4 { font-weight: 800; margin: 0; font-size: 1.2rem; }
    .hero-bar p  { margin: 0; opacity: .8; font-size: .85rem; }
    .hero-stat {
      background: rgba(255,255,255,.15); border-radius: 14px;
      padding: 12px 20px; text-align: center; min-width: 90px;
    }
    .hero-stat .num { font-size: 1.8rem; font-weight: 800; line-height: 1; }
    .hero-stat .lbl { font-size: .72rem; opacity: .8; margin-top: 2px; }

    /* ── Filtros ── */
    .filtros-bar {
      background: #fff; padding: 14px 24px;
      display: flex; align-items: center; gap: 10px; flex-wrap: wrap;
      border-bottom: 1px solid #e8e8e8;
    }
    .filtro-btn {
      border: 2px solid #e8e8e8; background: #fff; border-radius: 20px;
      padding: 6px 16px; font-size: .82rem; font-weight: 600; cursor: pointer;
      transition: all .2s; color: #555;
    }
    .filtro-btn:hover, .filtro-btn.activo { border-color: #00897b; background:#e0f2f1; color:#00695c; }
    .filtro-btn.f-pend  { border-color: #ffc107; }
    .filtro-btn.f-pend.activo  { background:#fff8e1; color:#856404; border-color:#ffc107; }
    .filtro-btn.f-proc  { border-color: #0dcaf0; }
    .filtro-btn.f-proc.activo  { background:#e3f8fc; color:#055160; border-color:#0dcaf0; }
    .filtro-btn.f-res   { border-color: #198754; }
    .filtro-btn.f-res.activo   { background:#d1f0e3; color:#0a3622; border-color:#198754; }

    /* ── Contenido ── */
    .content { padding: 24px; }

    /* ── Cards de solicitudes ── */
    .solicitud-card {
      background: #fff; border-radius: 18px;
      box-shadow: 0 2px 12px rgba(0,0,0,.07);
      overflow: hidden; transition: all .25s;
      animation: fadeUp .4s ease both;
      border-left: 5px solid #e8e8e8;
    }
    .solicitud-card:hover {
      transform: translateY(-4px);
      box-shadow: 0 8px 28px rgba(0,0,0,.13);
    }
    .solicitud-card.c-pend  { border-color: #ffc107; }
    .solicitud-card.c-proc  { border-color: #0dcaf0; }
    .solicitud-card.c-deriv { border-color: #0d6efd; }
    .solicitud-card.c-res   { border-color: #198754; }
    .solicitud-card.c-cerr  { border-color: #6c757d; }

    .card-top {
      padding: 16px 20px 12px;
      display: flex; align-items: flex-start; justify-content: space-between; gap:10px;
    }
    .card-codigo {
      font-family: 'Courier New', monospace; font-size: .8rem;
      font-weight: 700; color: #00695c;
      background: #e0f2f1; border-radius: 20px; padding: 3px 12px;
    }
    .card-asunto { font-weight: 700; font-size: .97rem; color: #1a1a1a; margin-top: 6px; }
    .card-desc   { font-size: .83rem; color: #777; margin-top: 3px;
      display: -webkit-box; -webkit-line-clamp: 2;
      -webkit-box-orient: vertical; overflow: hidden; }

    .card-mid {
      padding: 0 20px 14px;
      display: flex; align-items: center; gap: 10px; flex-wrap: wrap;
    }
    .citizen-box {
      display: flex; align-items: center; gap: 8px;
      background: #f8f9fa; border-radius: 10px; padding: 8px 12px; flex:1;
    }
    .citizen-box .avatar-sm {
      width: 34px; height: 34px; border-radius: 50%;
      background: linear-gradient(135deg,#00695c,#00897b);
      display: flex; align-items: center; justify-content: center;
      color: #fff; font-weight: 700; font-size: .9rem; flex-shrink: 0;
    }
    .citizen-box .c-name  { font-weight: 600; font-size: .87rem; }
    .citizen-box .c-info  { font-size: .74rem; color: #888; }

    .card-bot {
      padding: 12px 20px;
      border-top: 1px solid #f0f0f0;
      background: #fafafa;
      display: flex; align-items: center; justify-content: space-between; gap:8px;
      flex-wrap: wrap;
    }
    .card-fecha { font-size: .75rem; color: #aaa; }

    /* Badges tipo */
    .tbadge {
      font-size: .72rem; font-weight: 700; border-radius: 20px;
      padding: 3px 10px; display: inline-flex; align-items: center; gap:4px;
    }
    .tb-tramite  { background:#e3f2fd; color:#0d47a1; }
    .tb-consulta { background:#e0f2f1; color:#004d40; }
    .tb-pago     { background:#e8f5e9; color:#1b5e20; }
    .tb-reclamo  { background:#ffebee; color:#b71c1c; }

    /* Badges estado */
    .ebadge { font-size:.72rem;font-weight:700;border-radius:20px;padding:3px 10px; }
    .eb-pend  { background:#fff3cd; color:#856404; }
    .eb-proc  { background:#cff4fc; color:#055160; }
    .eb-deriv { background:#cfe2ff; color:#084298; }
    .eb-res   { background:#d1e7dd; color:#0a3622; }
    .eb-cerr  { background:#e2e3e5; color:#41464b; }

    /* Btn atender */
    .btn-atender {
      background: linear-gradient(135deg,#00695c,#00897b);
      color: #fff; border: none; border-radius: 20px;
      padding: 8px 20px; font-weight: 700; font-size: .84rem;
      text-decoration: none; transition: all .2s;
      display: inline-flex; align-items: center; gap: 6px;
    }
    .btn-atender:hover { transform: scale(1.04); box-shadow:0 4px 14px rgba(0,105,92,.35); color:#fff; }

    /* Estado vacío */
    .empty-state {
      text-align: center; padding: 60px 20px;
      background: #fff; border-radius: 20px;
      box-shadow: 0 2px 10px rgba(0,0,0,.06);
    }
    .empty-state .ei { font-size: 5rem; margin-bottom: 16px; display: block; }
    .empty-state h5  { color: #555; font-weight: 700; }
    .empty-state p   { color: #aaa; font-size: .9rem; }

    /* Búsqueda */
    .search-box {
      border: 2px solid #e8e8e8; border-radius: 20px;
      padding: 7px 16px; font-size: .88rem;
      outline: none; transition: .2s; width: 220px;
    }
    .search-box:focus { border-color: #00897b; }

    @keyframes fadeUp { from{opacity:0;transform:translateY(16px)} to{opacity:1;transform:translateY(0)} }
  </style>
</head>
<body>

<!-- ── NAVBAR ── -->
<nav class="navbar navbar-dark d-flex align-items-center justify-content-between px-4">
  <div class="d-flex align-items-center gap-3">
    <div style="width:38px;height:38px;border-radius:10px;background:rgba(255,255,255,.2);display:flex;align-items:center;justify-content:center;font-size:1.2rem">🎧</div>
    <div>
      <div class="brand-title">SAC — Personal de Atención</div>
      <div class="brand-sub">Municipalidad de San Agustín de Cajas</div>
    </div>
  </div>
  <div class="d-flex align-items-center gap-2">
    <a href="${pageContext.request.contextPath}/index.jsp"
       class="btn btn-sm rounded-pill" style="background:rgba(255,255,255,.15);color:#fff;border:none">
      <i class="bi bi-house"></i>
    </a>
    <a href="${pageContext.request.contextPath}/auth/logout"
       class="btn btn-sm rounded-pill" style="background:rgba(255,100,100,.3);color:#fff;border:none">
      <i class="bi bi-box-arrow-right me-1"></i>Salir
    </a>
  </div>
</nav>

<!-- ── HERO ── -->
<div class="hero-bar">
  <div class="d-flex align-items-center gap-3">
    <div class="avatar">
      ${sessionScope.usuario.nombre.charAt(0)}${sessionScope.usuario.apellido.charAt(0)}
    </div>
    <div>
      <h4>Buenos días, ${sessionScope.usuario.nombre} 👋</h4>
      <p>Panel de atención ciudadana — ${sessionScope.usuario.rol}</p>
    </div>
  </div>
  <div class="d-flex gap-3 flex-wrap">
    <div class="hero-stat">
      <div class="num">
        <c:set var="tot" value="0"/>
        <c:forEach var="s" items="${solicitudes}"><c:set var="tot" value="${tot+1}"/></c:forEach>
        ${tot}
      </div>
      <div class="lbl">Total</div>
    </div>
    <div class="hero-stat">
      <div class="num">
        <c:set var="cPend" value="0"/>
        <c:forEach var="s" items="${solicitudes}">
          <c:if test="${s.estado=='PENDIENTE'}"><c:set var="cPend" value="${cPend+1}"/></c:if>
        </c:forEach>
        ${cPend}
      </div>
      <div class="lbl">Pendientes</div>
    </div>
    <div class="hero-stat">
      <div class="num">
        <c:set var="cProc" value="0"/>
        <c:forEach var="s" items="${solicitudes}">
          <c:if test="${s.estado=='EN_PROCESO'}"><c:set var="cProc" value="${cProc+1}"/></c:if>
        </c:forEach>
        ${cProc}
      </div>
      <div class="lbl">En proceso</div>
    </div>
    <div class="hero-stat">
      <div class="num">
        <c:set var="cRes" value="0"/>
        <c:forEach var="s" items="${solicitudes}">
          <c:if test="${s.estado=='RESUELTO'}"><c:set var="cRes" value="${cRes+1}"/></c:if>
        </c:forEach>
        ${cRes}
      </div>
      <div class="lbl">Resueltas</div>
    </div>
  </div>
</div>

<!-- ── FILTROS ── -->
<div class="filtros-bar">
  <span class="text-muted small fw-semibold me-1">Filtrar:</span>
  <button class="filtro-btn activo" onclick="filtrar('todas',this)">Todas</button>
  <button class="filtro-btn f-pend"  onclick="filtrar('PENDIENTE',this)">⏳ Pendientes</button>
  <button class="filtro-btn f-proc"  onclick="filtrar('EN_PROCESO',this)">⚙️ En proceso</button>
  <button class="filtro-btn f-res"   onclick="filtrar('RESUELTO',this)">✅ Resueltas</button>
  <div class="ms-auto">
    <input type="text" class="search-box" id="buscar"
           placeholder="🔍 Buscar..." onkeyup="buscar()">
  </div>
  <div class="d-flex gap-2 ms-2">
    <a href="${pageContext.request.contextPath}/solicitud/mis"
       class="btn btn-sm rounded-pill" style="background:#e0f2f1;color:#00695c;font-weight:600;border:none">
      <i class="bi bi-person-check me-1"></i>Mis asignadas
    </a>
    <a href="${pageContext.request.contextPath}/solicitud/listar"
       class="btn btn-sm rounded-pill" style="background:#f0f4f8;color:#555;font-weight:600;border:none">
      <i class="bi bi-list-ul me-1"></i>Todas
    </a>
  </div>
</div>

<!-- ── CONTENIDO ── -->
<div class="content">

  <c:if test="${not empty param.msg}">
    <div class="alert alert-success rounded-3 shadow-sm mb-3 d-flex align-items-center gap-2">
      <i class="bi bi-check-circle-fill text-success fs-5"></i>
      Operación realizada correctamente.
      <button type="button" class="btn-close ms-auto" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <c:choose>
    <c:when test="${empty solicitudes}">
      <div class="empty-state">
        <span class="ei">📭</span>
        <h5>No tienes solicitudes asignadas</h5>
        <p>Cuando el administrador te asigne solicitudes, aparecerán aquí.</p>
        <a href="${pageContext.request.contextPath}/solicitud/listar"
           class="btn-atender mt-2 d-inline-flex">
          <i class="bi bi-list-ul"></i> Ver todas las solicitudes
        </a>
      </div>
    </c:when>
    <c:otherwise>
      <div class="row g-3" id="cards-container">
        <c:forEach var="s" items="${solicitudes}" varStatus="st">

          <c:set var="cardClass" value="c-pend"/>
          <c:if test="${s.estado=='EN_PROCESO'}"><c:set var="cardClass" value="c-proc"/></c:if>
          <c:if test="${s.estado=='DERIVADO'}">  <c:set var="cardClass" value="c-deriv"/></c:if>
          <c:if test="${s.estado=='RESUELTO'}">  <c:set var="cardClass" value="c-res"/></c:if>
          <c:if test="${s.estado=='CERRADO'}">   <c:set var="cardClass" value="c-cerr"/></c:if>

          <div class="col-md-6 col-lg-4 sol-item"
               data-estado="${s.estado}"
               data-busq="${s.ciudadanoNombre} ${s.asunto} ${s.codigoSeguimiento}"
               style="animation-delay:${st.index * 0.06}s">
            <div class="solicitud-card ${cardClass} h-100">

              <div class="card-top">
                <div style="flex:1">
                  <div class="d-flex align-items-center gap-2 flex-wrap">
                    <span class="card-codigo">${s.codigoSeguimiento}</span>

                    <c:choose>
                      <c:when test="${s.tipo=='TRAMITE'}">
                        <span class="tbadge tb-tramite">📋 Trámite</span>
                      </c:when>
                      <c:when test="${s.tipo=='CONSULTA'}">
                        <span class="tbadge tb-consulta">💬 Consulta</span>
                      </c:when>
                      <c:when test="${s.tipo=='PAGO'}">
                        <span class="tbadge tb-pago">💳 Pago</span>
                      </c:when>
                      <c:otherwise>
                        <span class="tbadge tb-reclamo">⚠️ Reclamo</span>
                      </c:otherwise>
                    </c:choose>
                  </div>
                  <div class="card-asunto">${s.asunto}</div>
                  <c:if test="${not empty s.descripcion}">
                    <div class="card-desc">${s.descripcion}</div>
                  </c:if>
                </div>
                <!-- Estado badge -->
                <div>
                  <c:choose>
                    <c:when test="${s.estado=='PENDIENTE'}">
                      <span class="ebadge eb-pend">⏳ Pendiente</span>
                    </c:when>
                    <c:when test="${s.estado=='EN_PROCESO'}">
                      <span class="ebadge eb-proc">⚙️ En proceso</span>
                    </c:when>
                    <c:when test="${s.estado=='DERIVADO'}">
                      <span class="ebadge eb-deriv">↗️ Derivado</span>
                    </c:when>
                    <c:when test="${s.estado=='RESUELTO'}">
                      <span class="ebadge eb-res">✅ Resuelto</span>
                    </c:when>
                    <c:otherwise>
                      <span class="ebadge eb-cerr">🔒 Cerrado</span>
                    </c:otherwise>
                  </c:choose>
                </div>
              </div>

              <div class="card-mid">
                <div class="citizen-box">
                  <div class="avatar-sm">
                    ${s.ciudadanoNombre.charAt(0)}
                  </div>
                  <div>
                    <div class="c-name">${s.ciudadanoNombre}</div>
                    <div class="c-info">
                      DNI: ${s.ciudadanoDni}
                      <c:if test="${not empty s.ciudadanoTelefono}">
                        &nbsp;·&nbsp;<i class="bi bi-telephone"></i> ${s.ciudadanoTelefono}
                      </c:if>
                    </div>
                  </div>
                </div>
              </div>

              <div class="card-bot">
                <div class="card-fecha">
                  <i class="bi bi-calendar3 me-1"></i>
                  <fmt:formatDate value="${s.fechaRegistro}" pattern="dd/MM/yyyy HH:mm"/>
                  <c:if test="${not empty s.areaDerivaion}">
                    <span class="ms-2 badge bg-light text-dark border">
                      <i class="bi bi-building me-1"></i>${s.areaDerivaion}
                    </span>
                  </c:if>
                </div>
                <a href="${pageContext.request.contextPath}/solicitud/detalle?id=${s.id}"
                   class="btn-atender">
                  <i class="bi bi-pencil-square"></i> Atender
                </a>
              </div>

            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  let filtroActual = 'todas';

  function filtrar(estado, btn) {
    filtroActual = estado;
    document.querySelectorAll('.filtro-btn').forEach(b => b.classList.remove('activo'));
    btn.classList.add('activo');
    aplicarFiltros();
  }

  function buscar() {
    aplicarFiltros();
  }

  function aplicarFiltros() {
    const q = document.getElementById('buscar').value.toLowerCase();
    document.querySelectorAll('.sol-item').forEach(el => {
      const matchEstado = filtroActual === 'todas' || el.dataset.estado === filtroActual;
      const matchBusq   = el.dataset.busq.toLowerCase().includes(q);
      el.style.display  = matchEstado && matchBusq ? '' : 'none';
    });
  }
</script>
</body>
</html>
