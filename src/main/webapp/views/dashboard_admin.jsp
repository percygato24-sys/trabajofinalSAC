<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC — Panel Administrador</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <style>
    :root {
      --sac-primary: #1a3a5c;
      --sac-accent:  #2e86c1;
      --sac-gold:    #f0a500;
    }
    body { background: #f0f4f8; font-family: 'Segoe UI', sans-serif; }

    /* ── Sidebar ── */
    #sidebar {
      width: 240px; min-height: 100vh;
      background: var(--sac-primary);
      position: fixed; top: 0; left: 0; z-index: 100;
      display: flex; flex-direction: column;
    }
    #sidebar .brand {
      padding: 20px 16px 12px;
      border-bottom: 1px solid rgba(255,255,255,.15);
    }
    #sidebar .brand img { width: 48px; border-radius: 8px; }
    #sidebar .brand h6 { color: #fff; font-size: .82rem; margin: 6px 0 2px; }
    #sidebar .brand small { color: rgba(255,255,255,.55); font-size: .72rem; }
    #sidebar .nav-link {
      color: rgba(255,255,255,.75); padding: 10px 20px;
      border-radius: 0; display: flex; align-items: center; gap: 10px;
      font-size: .88rem; transition: background .2s;
    }
    #sidebar .nav-link:hover, #sidebar .nav-link.active {
      background: rgba(255,255,255,.12); color: #fff;
    }
    #sidebar .nav-link i { font-size: 1.1rem; }
    #sidebar .section-label {
      color: rgba(255,255,255,.35); font-size: .68rem;
      text-transform: uppercase; letter-spacing: .08em;
      padding: 14px 20px 4px;
    }
    #sidebar .user-box {
      margin-top: auto; padding: 14px 16px;
      border-top: 1px solid rgba(255,255,255,.15);
      color: rgba(255,255,255,.8); font-size: .82rem;
    }

    /* ── Main content ── */
    #main { margin-left: 240px; padding: 24px; }

    /* ── Topbar ── */
    .topbar {
      background: #fff; border-radius: 12px;
      padding: 12px 20px; margin-bottom: 24px;
      display: flex; align-items: center; justify-content: space-between;
      box-shadow: 0 2px 8px rgba(0,0,0,.07);
    }
    .topbar h5 { margin: 0; color: var(--sac-primary); font-weight: 700; }

    /* ── KPI cards ── */
    .kpi-card {
      border-radius: 14px; padding: 20px 22px;
      color: #fff; position: relative; overflow: hidden;
      box-shadow: 0 4px 16px rgba(0,0,0,.12);
    }
    .kpi-card .kpi-num { font-size: 2.4rem; font-weight: 800; line-height: 1; }
    .kpi-card .kpi-label { font-size: .82rem; opacity: .88; margin-top: 4px; }
    .kpi-card .kpi-icon {
      position: absolute; right: 16px; top: 16px;
      font-size: 2.8rem; opacity: .2;
    }
    .kpi-card.bg-pend  { background: linear-gradient(135deg,#f39c12,#f0a500); }
    .kpi-card.bg-proc  { background: linear-gradient(135deg,#2980b9,#1abc9c); }
    .kpi-card.bg-deriv { background: linear-gradient(135deg,#8e44ad,#2980b9); }
    .kpi-card.bg-res   { background: linear-gradient(135deg,#27ae60,#1e8449); }
    .kpi-card.bg-cerr  { background: linear-gradient(135deg,#636e72,#2d3436); }
    .kpi-card.bg-total { background: linear-gradient(135deg,var(--sac-primary),var(--sac-accent)); }

    /* ── Table ── */
    .tbl-wrap { background: #fff; border-radius: 14px; overflow: hidden; box-shadow: 0 2px 10px rgba(0,0,0,.07); }
    .tbl-wrap thead th { background: var(--sac-primary); color: #fff; border: none; }
    .tbl-wrap tbody tr:hover { background: #eaf4fb; }

    /* ── Tab pills ── */
    .nav-pills .nav-link { border-radius: 20px; color: var(--sac-primary); font-size: .88rem; }
    .nav-pills .nav-link.active { background: var(--sac-primary); }

    /* ── Chart bar ── */
    .mini-bar { height: 10px; border-radius: 5px; }

    /* ── Badge estado ── */
    .badge-estado { font-size: .75rem; padding: 4px 10px; border-radius: 20px; }
  </style>
</head>
<body>

<!-- ══════════════ SIDEBAR ══════════════ -->
<div id="sidebar">
  <div class="brand d-flex align-items-center gap-2">
    <div>
      <h6 class="mb-0">Municipalidad</h6>
      <small>San Agustín de Cajas</small>
    </div>
  </div>

  <div class="section-label">Principal</div>
  <a href="${pageContext.request.contextPath}/solicitud/listar" class="nav-link active">
    <i class="bi bi-grid-1x2-fill"></i> Dashboard
  </a>
  <a href="${pageContext.request.contextPath}/reporte/ver" class="nav-link">
    <i class="bi bi-bar-chart-fill"></i> Reportes
  </a>

  <div class="section-label">Gestión</div>
  <a href="#tabSolicitudes" class="nav-link" data-bs-toggle="pill">
    <i class="bi bi-clipboard2-check-fill"></i> Solicitudes
  </a>
  <a href="#tabPersonal" class="nav-link" onclick="showTab('tabPersonal')">
    <i class="bi bi-people-fill"></i> Personal
  </a>
  <a href="#tabRegistro" class="nav-link" onclick="showTab('tabRegistro')">
    <i class="bi bi-person-plus-fill"></i> Registrar Personal
  </a>

  <div class="section-label">Sistema</div>
  <a href="${pageContext.request.contextPath}/index.jsp" class="nav-link">
    <i class="bi bi-house-fill"></i> Ir al Inicio
  </a>
  <a href="${pageContext.request.contextPath}/auth/logout" class="nav-link text-danger-emphasis">
    <i class="bi bi-box-arrow-right"></i> Cerrar sesión
  </a>

  <div class="user-box">
    <i class="bi bi-person-badge-fill me-1"></i>
    <strong>${sessionScope.usuario.nombreCompleto}</strong><br>
    <span class="text-warning">Administrador</span>
  </div>
</div>

<!-- ══════════════ MAIN ══════════════ -->
<div id="main">

  <!-- TOPBAR -->
  <div class="topbar">
    <div>
      <h5><i class="bi bi-speedometer2 me-2 text-primary"></i>Panel de Administración — SAC</h5>
      <small class="text-muted">Municipalidad Distrital de San Agustín de Cajas</small>
    </div>
    <div class="d-flex align-items-center gap-3">
      <span class="badge bg-success px-3 py-2">
        <i class="bi bi-circle-fill me-1" style="font-size:.5rem"></i> Sistema activo
      </span>
      <span class="text-muted small">
        <i class="bi bi-calendar3"></i>
        <jsp:useBean id="now" class="java.util.Date"/>
        <fmt:formatDate value="${now}" pattern="dd/MM/yyyy HH:mm"/>
      </span>
    </div>
  </div>

  <!-- ALERTAS -->
  <c:if test="${not empty param.msg}">
    <div class="alert alert-success alert-dismissible fade show rounded-3 shadow-sm">
      <i class="bi bi-check-circle-fill me-2"></i>
      <c:choose>
        <c:when test="${param.msg == 'EstadoActualizado'}">Estado actualizado correctamente.</c:when>
        <c:when test="${param.msg == 'Derivado'}">Solicitud derivada correctamente.</c:when>
        <c:when test="${param.msg == 'PersonalCreado'}">Personal registrado correctamente.</c:when>
        <c:otherwise>Operación realizada con éxito.</c:otherwise>
      </c:choose>
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <!-- ── KPI CARDS ── -->
  <div class="row g-3 mb-4">
    <div class="col-6 col-md-2">
      <div class="kpi-card bg-total">
        <div class="kpi-num">${empty solicitudes ? 0 : solicitudes.size()}</div>
        <div class="kpi-label">Total solicitudes</div>
        <i class="bi bi-collection-fill kpi-icon"></i>
      </div>
    </div>
    <div class="col-6 col-md-2">
      <div class="kpi-card bg-pend">
        <div class="kpi-num">
          <c:set var="cPend" value="0"/>
          <c:forEach var="s" items="${solicitudes}">
            <c:if test="${s.estado == 'PENDIENTE'}"><c:set var="cPend" value="${cPend + 1}"/></c:if>
          </c:forEach>
          ${cPend}
        </div>
        <div class="kpi-label">Pendientes</div>
        <i class="bi bi-hourglass-split kpi-icon"></i>
      </div>
    </div>
    <div class="col-6 col-md-2">
      <div class="kpi-card bg-proc">
        <div class="kpi-num">
          <c:set var="cProc" value="0"/>
          <c:forEach var="s" items="${solicitudes}">
            <c:if test="${s.estado == 'EN_PROCESO'}"><c:set var="cProc" value="${cProc + 1}"/></c:if>
          </c:forEach>
          ${cProc}
        </div>
        <div class="kpi-label">En proceso</div>
        <i class="bi bi-gear-fill kpi-icon"></i>
      </div>
    </div>
    <div class="col-6 col-md-2">
      <div class="kpi-card bg-deriv">
        <div class="kpi-num">
          <c:set var="cDer" value="0"/>
          <c:forEach var="s" items="${solicitudes}">
            <c:if test="${s.estado == 'DERIVADO'}"><c:set var="cDer" value="${cDer + 1}"/></c:if>
          </c:forEach>
          ${cDer}
        </div>
        <div class="kpi-label">Derivadas</div>
        <i class="bi bi-arrow-left-right kpi-icon"></i>
      </div>
    </div>
    <div class="col-6 col-md-2">
      <div class="kpi-card bg-res">
        <div class="kpi-num">
          <c:set var="cRes" value="0"/>
          <c:forEach var="s" items="${solicitudes}">
            <c:if test="${s.estado == 'RESUELTO'}"><c:set var="cRes" value="${cRes + 1}"/></c:if>
          </c:forEach>
          ${cRes}
        </div>
        <div class="kpi-label">Resueltas</div>
        <i class="bi bi-check-circle-fill kpi-icon"></i>
      </div>
    </div>
    <div class="col-6 col-md-2">
      <div class="kpi-card bg-cerr">
        <div class="kpi-num">
          <c:set var="cCerr" value="0"/>
          <c:forEach var="s" items="${solicitudes}">
            <c:if test="${s.estado == 'CERRADO'}"><c:set var="cCerr" value="${cCerr + 1}"/></c:if>
          </c:forEach>
          ${cCerr}
        </div>
        <div class="kpi-label">Cerradas</div>
        <i class="bi bi-lock-fill kpi-icon"></i>
      </div>
    </div>
  </div>

  <!-- ── TABS ── -->
  <div class="bg-white rounded-4 shadow-sm p-3 mb-4">
    <ul class="nav nav-pills gap-2 mb-3" id="adminTabs">
      <li class="nav-item">
        <a class="nav-link active" id="tab-sol-btn" data-bs-toggle="tab" href="#tabSolicitudes">
          <i class="bi bi-clipboard2-check"></i> Solicitudes
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" id="tab-pagos-btn" data-bs-toggle="tab" href="#tabPagos">
          <i class="bi bi-cash-coin"></i> Pagos
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" id="tab-reg-btn" data-bs-toggle="tab" href="#tabRegistro">
          <i class="bi bi-person-plus"></i> Registrar Personal
        </a>
      </li>
      <li class="nav-item ms-auto">
        <!-- Búsqueda rápida -->
        <input type="text" id="busqTabla" class="form-control form-control-sm"
               placeholder="🔍 Buscar solicitud..." style="width:220px"
               onkeyup="filtrarTabla()">
      </li>
    </ul>

    <div class="tab-content">

      <!-- TAB SOLICITUDES -->
      <div class="tab-pane fade show active" id="tabSolicitudes">

        <!-- Filtros por estado -->
        <div class="d-flex gap-2 mb-3 flex-wrap">
          <span class="text-muted small align-self-center me-1">Filtrar:</span>
          <a href="${pageContext.request.contextPath}/solicitud/listar"
             class="btn btn-sm btn-dark rounded-pill">Todas</a>
          <a href="${pageContext.request.contextPath}/solicitud/listar?estado=PENDIENTE"
             class="btn btn-sm btn-warning text-dark rounded-pill">Pendientes</a>
          <a href="${pageContext.request.contextPath}/solicitud/listar?estado=EN_PROCESO"
             class="btn btn-sm btn-info text-dark rounded-pill">En Proceso</a>
          <a href="${pageContext.request.contextPath}/solicitud/listar?estado=DERIVADO"
             class="btn btn-sm btn-primary rounded-pill">Derivadas</a>
          <a href="${pageContext.request.contextPath}/solicitud/listar?estado=RESUELTO"
             class="btn btn-sm btn-success rounded-pill">Resueltas</a>
          <a href="${pageContext.request.contextPath}/solicitud/listar?estado=CERRADO"
             class="btn btn-sm btn-secondary rounded-pill">Cerradas</a>
        </div>

        <div class="tbl-wrap">
          <table class="table table-hover align-middle mb-0" id="tablaSolicitudes">
            <thead>
              <tr>
                <th>#</th>
                <th>Código</th>
                <th>Tipo</th>
                <th>Asunto</th>
                <th>Ciudadano</th>
                <th>Estado</th>
                <th>Área asignada</th>
                <th>Fecha registro</th>
                <th>Acciones</th>
              </tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${empty solicitudes}">
                  <tr><td colspan="9" class="text-center text-muted py-5">
                    <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                    No hay solicitudes registradas aún.
                  </td></tr>
                </c:when>
                <c:otherwise>
                  <c:forEach var="s" items="${solicitudes}" varStatus="st">
                    <tr>
                      <td class="text-muted small">${st.index + 1}</td>
                      <td><code class="text-primary">${s.codigoSeguimiento}</code></td>
                      <td>
                        <c:choose>
                          <c:when test="${s.tipo == 'TRAMITE'}">
                            <span class="badge bg-primary badge-estado"><i class="bi bi-file-earmark-text me-1"></i>Trámite</span>
                          </c:when>
                          <c:when test="${s.tipo == 'CONSULTA'}">
                            <span class="badge bg-info text-dark badge-estado"><i class="bi bi-question-circle me-1"></i>Consulta</span>
                          </c:when>
                          <c:when test="${s.tipo == 'PAGO'}">
                            <span class="badge bg-success badge-estado"><i class="bi bi-cash me-1"></i>Pago</span>
                          </c:when>
                          <c:otherwise>
                            <span class="badge bg-danger badge-estado"><i class="bi bi-exclamation-triangle me-1"></i>Reclamo</span>
                          </c:otherwise>
                        </c:choose>
                      </td>
                      <td style="max-width:180px">
                        <span title="${s.descripcion}">${s.asunto}</span>
                      </td>
                      <td>
                        <div class="fw-semibold">${s.ciudadanoNombre}</div>
                        <small class="text-muted">DNI: ${s.ciudadanoDni}</small><br>
                        <small class="text-muted"><i class="bi bi-telephone"></i> ${s.ciudadanoTelefono}</small>
                      </td>
                      <td>
                        <c:choose>
                          <c:when test="${s.estado == 'PENDIENTE'}">
                            <span class="badge bg-warning text-dark badge-estado"><i class="bi bi-hourglass-split me-1"></i>Pendiente</span>
                          </c:when>
                          <c:when test="${s.estado == 'EN_PROCESO'}">
                            <span class="badge bg-info text-dark badge-estado"><i class="bi bi-gear me-1"></i>En Proceso</span>
                          </c:when>
                          <c:when test="${s.estado == 'DERIVADO'}">
                            <span class="badge bg-primary badge-estado"><i class="bi bi-arrow-right me-1"></i>Derivado</span>
                          </c:when>
                          <c:when test="${s.estado == 'RESUELTO'}">
                            <span class="badge bg-success badge-estado"><i class="bi bi-check2 me-1"></i>Resuelto</span>
                          </c:when>
                          <c:otherwise>
                            <span class="badge bg-secondary badge-estado"><i class="bi bi-lock me-1"></i>Cerrado</span>
                          </c:otherwise>
                        </c:choose>
                      </td>
                      <td><small>${not empty s.areaDerivaion ? s.areaDerivaion : '—'}</small></td>
                      <td>
                        <small><fmt:formatDate value="${s.fechaRegistro}" pattern="dd/MM/yyyy"/><br>
                        <fmt:formatDate value="${s.fechaRegistro}" pattern="HH:mm"/></small>
                      </td>
                      <td>
                        <a href="${pageContext.request.contextPath}/solicitud/detalle?id=${s.id}"
                           class="btn btn-sm btn-primary rounded-pill px-3">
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

      <!-- TAB PAGOS -->
      <div class="tab-pane fade" id="tabPagos">
        <style>
          @keyframes slideIn { from{opacity:0;transform:translateX(-20px)} to{opacity:1;transform:translateX(0)} }
          .pago-card { border-radius:16px; overflow:hidden; box-shadow:0 4px 20px rgba(0,0,0,.1);
            transition: transform .2s, box-shadow .2s; animation: slideIn .4s ease both; }
          .pago-card:hover { transform:translateY(-4px); box-shadow:0 8px 28px rgba(0,0,0,.18); }
          .pago-card .pago-header { padding:16px 20px; display:flex; align-items:center; gap:14px; }
          .pago-card .pago-logo { width:72px; height:40px; border-radius:8px; object-fit:contain; background:#fff; padding:4px; }
          .pago-card .pago-body { background:#fff; padding:16px 20px; }
          .pago-badge { font-size:.72rem; padding:4px 12px; border-radius:20px; font-weight:700; }
          .metodo-pill { display:inline-flex; align-items:center; gap:6px; background:#f0f4ff;
            border:1.5px solid #c5cae9; border-radius:20px; padding:4px 12px; font-size:.8rem; font-weight:600; }
        </style>

        <div class="d-flex align-items-center justify-content-between mb-3">
          <div>
            <h6 class="fw-bold mb-0" style="color:var(--sac-primary)">
              <i class="bi bi-cash-stack me-2 text-success"></i>Pagos registrados
            </h6>
            <small class="text-muted">Solicitudes de tipo PAGO enviadas por ciudadanos</small>
          </div>
          <div class="d-flex gap-2">
            <img src="${pageContext.request.contextPath}/img/pagos/yape.svg"   style="height:28px;border-radius:6px" title="Yape">
            <img src="${pageContext.request.contextPath}/img/pagos/plin.svg"   style="height:28px;border-radius:6px" title="Plin">
            <img src="${pageContext.request.contextPath}/img/pagos/bcp.svg"    style="height:28px;border-radius:6px" title="BCP">
            <img src="${pageContext.request.contextPath}/img/pagos/bbva.svg"   style="height:28px;border-radius:6px" title="BBVA">
            <img src="${pageContext.request.contextPath}/img/pagos/interbank.svg" style="height:28px;border-radius:6px" title="Interbank">
            <img src="${pageContext.request.contextPath}/img/pagos/nacion.svg" style="height:28px;border-radius:6px" title="Bco. Nación">
            <img src="${pageContext.request.contextPath}/img/pagos/cash.svg"   style="height:28px;border-radius:6px" title="Caja">
          </div>
        </div>

        <div class="row g-3" id="pagos-grid">
          <c:set var="hayPagos" value="false"/>
          <c:forEach var="s" items="${solicitudes}" varStatus="st">
            <c:if test="${s.tipo == 'PAGO'}">
              <c:set var="hayPagos" value="true"/>
              <c:set var="metodo" value="${s.descripcion}"/>
              <%-- Detectar método del texto de descripción --%>
              <c:set var="logoFile" value="cash.svg"/>
              <c:if test="${fn:containsIgnoreCase(s.descripcion,'yape') or fn:containsIgnoreCase(s.descripcion,'Yape')}">
                <c:set var="logoFile" value="yape.svg"/>
              </c:if>
              <c:if test="${fn:containsIgnoreCase(s.descripcion,'plin')}"><c:set var="logoFile" value="plin.svg"/></c:if>
              <c:if test="${fn:containsIgnoreCase(s.descripcion,'bcp') or fn:containsIgnoreCase(s.descripcion,'BCP')}"><c:set var="logoFile" value="bcp.svg"/></c:if>
              <c:if test="${fn:containsIgnoreCase(s.descripcion,'bbva')}"><c:set var="logoFile" value="bbva.svg"/></c:if>
              <c:if test="${fn:containsIgnoreCase(s.descripcion,'interbank')}"><c:set var="logoFile" value="interbank.svg"/></c:if>
              <c:if test="${fn:containsIgnoreCase(s.descripcion,'naci')}"><c:set var="logoFile" value="nacion.svg"/></c:if>

              <div class="col-md-6 col-lg-4" style="animation-delay:${st.index * 0.08}s">
                <div class="pago-card">
                  <div class="pago-header"
                       style="background:linear-gradient(135deg,#1b5e20,#2e7d32)">
                    <img src="${pageContext.request.contextPath}/img/pagos/${logoFile}"
                         class="pago-logo" alt="logo">
                    <div class="text-white">
                      <div class="fw-bold" style="font-size:.95rem">${s.asunto}</div>
                      <div style="font-size:.75rem;opacity:.8">${s.codigoSeguimiento}</div>
                    </div>
                    <div class="ms-auto">
                      <c:choose>
                        <c:when test="${s.estado == 'PENDIENTE'}">
                          <span class="pago-badge bg-warning text-dark">Pendiente</span>
                        </c:when>
                        <c:when test="${s.estado == 'RESUELTO'}">
                          <span class="pago-badge bg-success text-white">Pagado</span>
                        </c:when>
                        <c:otherwise>
                          <span class="pago-badge bg-light text-dark">${s.estado}</span>
                        </c:otherwise>
                      </c:choose>
                    </div>
                  </div>
                  <div class="pago-body">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                      <div>
                        <div class="fw-bold small">${s.ciudadanoNombre}</div>
                        <div class="text-muted" style="font-size:.75rem">
                          DNI: ${s.ciudadanoDni}
                          <c:if test="${not empty s.ciudadanoTelefono}">
                            &nbsp;·&nbsp;<i class="bi bi-telephone"></i> ${s.ciudadanoTelefono}
                          </c:if>
                        </div>
                      </div>
                      <div class="text-muted small text-end">
                        <fmt:formatDate value="${s.fechaRegistro}" pattern="dd/MM/yyyy"/>
                      </div>
                    </div>
                    <c:if test="${not empty s.descripcion}">
                      <div class="mb-2">
                        <span class="metodo-pill">
                          <i class="bi bi-credit-card"></i>
                          ${s.descripcion}
                        </span>
                      </div>
                    </c:if>
                    <div class="d-flex justify-content-end">
                      <a href="${pageContext.request.contextPath}/solicitud/detalle?id=${s.id}"
                         class="btn btn-sm btn-success rounded-pill px-3">
                        <i class="bi bi-eye"></i> Ver detalle
                      </a>
                    </div>
                  </div>
                </div>
              </div>
            </c:if>
          </c:forEach>

          <c:if test="${!hayPagos}">
            <div class="col-12">
              <div class="text-center py-5" style="background:#f8fffe;border-radius:16px;border:2px dashed #a5d6a7">
                <div style="font-size:4rem">💳</div>
                <h6 class="mt-3 text-muted">No hay pagos registrados aún</h6>
                <p class="text-muted small">Cuando los ciudadanos envíen solicitudes de pago, aparecerán aquí.</p>
              </div>
            </div>
          </c:if>
        </div>
      </div><!-- /tabPagos -->

      <!-- TAB REGISTRAR PERSONAL -->
      <div class="tab-pane fade" id="tabRegistro">
        <div class="row g-4">
          <div class="col-md-6">
            <div class="card border-0 shadow-sm rounded-4">
              <div class="card-header rounded-top-4"
                   style="background:var(--sac-primary);color:#fff">
                <i class="bi bi-person-plus-fill me-2"></i>Registrar nuevo personal
              </div>
              <div class="card-body">
                <form action="${pageContext.request.contextPath}/auth/registro" method="post">
                  <div class="row g-2">
                    <div class="col-6">
                      <label class="form-label small">Nombre *</label>
                      <input type="text" name="nombre" class="form-control" required maxlength="80">
                    </div>
                    <div class="col-6">
                      <label class="form-label small">Apellido *</label>
                      <input type="text" name="apellido" class="form-control" required maxlength="80">
                    </div>
                    <div class="col-6">
                      <label class="form-label small">DNI *</label>
                      <input type="text" name="dni" class="form-control" required pattern="\d{8}" maxlength="8">
                    </div>
                    <div class="col-6">
                      <label class="form-label small">Teléfono</label>
                      <input type="text" name="telefono" class="form-control" maxlength="15">
                    </div>
                    <div class="col-12">
                      <label class="form-label small">Correo *</label>
                      <input type="email" name="correo" class="form-control" required maxlength="100">
                    </div>
                    <div class="col-12">
                      <label class="form-label small">Contraseña inicial *</label>
                      <input type="password" name="password" class="form-control" required minlength="6">
                    </div>
                    <div class="col-12 mt-2">
                      <button type="submit" class="btn btn-dark w-100 rounded-pill">
                        <i class="bi bi-person-check-fill me-1"></i> Registrar personal
                      </button>
                    </div>
                  </div>
                </form>
              </div>
            </div>
          </div>

          <!-- Info de roles -->
          <div class="col-md-6">
            <div class="card border-0 shadow-sm rounded-4 h-100"
                 style="background:var(--sac-primary);color:#fff">
              <div class="card-body p-4">
                <h6 class="fw-bold mb-3"><i class="bi bi-shield-lock-fill me-2"></i>Roles del sistema</h6>
                <div class="mb-3 p-3 rounded-3" style="background:rgba(255,255,255,.1)">
                  <div class="fw-bold"><i class="bi bi-person-fill-gear me-2 text-warning"></i>Administrador</div>
                  <small class="opacity-75">Acceso total: reportes, derivación, gestión de personal, configuración del sistema.</small>
                </div>
                <div class="mb-3 p-3 rounded-3" style="background:rgba(255,255,255,.1)">
                  <div class="fw-bold"><i class="bi bi-headset me-2 text-info"></i>Personal de Atención</div>
                  <small class="opacity-75">Atiende solicitudes asignadas, cambia estados y registra observaciones.</small>
                </div>
                <div class="p-3 rounded-3" style="background:rgba(255,255,255,.1)">
                  <div class="fw-bold"><i class="bi bi-person-fill me-2 text-success"></i>Ciudadano</div>
                  <small class="opacity-75">Acceso público, sin cuenta. Registra solicitudes y consulta su estado.</small>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div><!-- /tabRegistro -->

    </div><!-- /tab-content -->
  </div>

  <!-- FOOTER -->
  <div class="text-center text-muted small mt-3">
    SAC v1.0 — Municipalidad Distrital de San Agustín de Cajas &copy; 2024
  </div>
</div><!-- /main -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function showTab(id) {
    document.getElementById('tab-' + (id === 'tabRegistro' ? 'reg' : 'sol') + '-btn').click();
  }
  function filtrarTabla() {
    const q = document.getElementById('busqTabla').value.toLowerCase();
    document.querySelectorAll('#tablaSolicitudes tbody tr').forEach(tr => {
      tr.style.display = tr.innerText.toLowerCase().includes(q) ? '' : 'none';
    });
  }
  // Activar tab por URL
  const tab = new URLSearchParams(location.search).get('tab');
  if (tab === 'personal') document.getElementById('tab-reg-btn').click();
</script>
</body>
</html>
