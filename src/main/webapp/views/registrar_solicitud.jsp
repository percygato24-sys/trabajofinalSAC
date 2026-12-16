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
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700;800&family=Inter:wght@400;500&display=swap" rel="stylesheet">
  <style>
    * { font-family: 'Inter', sans-serif; }
    h1,h2,h3,h4,h5,h6,.fw-bold,.fw-semibold { font-family: 'Poppins', sans-serif; }

    /* ── Temas por tipo ── */
    body.tipo-TRAMITE  { background: linear-gradient(135deg,#0d47a1 0%,#1565c0 50%,#283593 100%); }
    body.tipo-CONSULTA { background: linear-gradient(135deg,#00695c 0%,#00897b 50%,#004d40 100%); }
    body.tipo-PAGO     { background: linear-gradient(135deg,#1b5e20 0%,#2e7d32 50%,#558b2f 100%); }
    body.tipo-RECLAMO  { background: linear-gradient(135deg,#b71c1c 0%,#c62828 50%,#880e4f 100%); }
    body               { background: linear-gradient(135deg,#1a237e,#283593); min-height:100vh; }

    /* ── Navbar ── */
    .navbar {
      background: rgba(0,0,0,0.3) !important;
      backdrop-filter: blur(10px);
      border-bottom: 1px solid rgba(255,255,255,0.1);
    }

    /* ── Selector de tipo (pantalla inicial) ── */
    #selector-screen {
      min-height: calc(100vh - 70px);
      display: flex; flex-direction: column;
      align-items: center; justify-content: center;
      padding: 40px 20px;
    }
    #selector-screen h2 {
      color: #fff; font-size: 2rem; font-weight: 800;
      text-align: center; margin-bottom: 8px;
    }
    #selector-screen p { color: rgba(255,255,255,.75); text-align:center; margin-bottom:36px; }

    .tipo-card {
      border-radius: 20px; padding: 32px 24px; text-align: center;
      cursor: pointer; border: 2px solid transparent;
      transition: all .3s cubic-bezier(.34,1.56,.64,1);
      text-decoration: none; display: block;
      position: relative; overflow: hidden;
    }
    .tipo-card::before {
      content: ''; position: absolute; inset: 0; opacity: 0;
      transition: opacity .3s;
    }
    .tipo-card:hover { transform: translateY(-8px) scale(1.03); border-color: rgba(255,255,255,.5); }
    .tipo-card:hover::before { opacity: 1; }
    .tipo-card:active { transform: scale(.97); }

    .tc-tramite  { background: rgba(255,255,255,.12); color:#fff; }
    .tc-tramite::before  { background: linear-gradient(135deg,rgba(66,133,244,.3),rgba(255,255,255,.1)); }
    .tc-tramite:hover    { background: rgba(66,133,244,.35); color:#fff; }

    .tc-consulta { background: rgba(255,255,255,.12); color:#fff; }
    .tc-consulta:hover   { background: rgba(0,188,212,.35); color:#fff; }

    .tc-pago     { background: rgba(255,255,255,.12); color:#fff; }
    .tc-pago:hover       { background: rgba(76,175,80,.35); color:#fff; }

    .tc-reclamo  { background: rgba(255,255,255,.12); color:#fff; }
    .tc-reclamo:hover    { background: rgba(244,67,54,.35); color:#fff; }

    .tipo-card .tipo-icon {
      font-size: 3.2rem; margin-bottom: 14px;
      display: block; transition: transform .3s;
    }
    .tipo-card:hover .tipo-icon { transform: scale(1.2) rotate(-5deg); }
    .tipo-card .tipo-title { font-size: 1.2rem; font-weight: 700; font-family:'Poppins',sans-serif; }
    .tipo-card .tipo-desc  { font-size: .82rem; opacity: .8; margin-top: 6px; }

    /* ── Formulario ── */
    #form-screen { display: none; min-height: calc(100vh - 70px); padding: 32px 16px; }

    .form-wrapper {
      max-width: 720px; margin: 0 auto;
      background: rgba(255,255,255,.97);
      border-radius: 24px;
      box-shadow: 0 20px 60px rgba(0,0,0,.3);
      overflow: hidden;
    }

    .form-header {
      padding: 28px 32px;
      display: flex; align-items: center; gap: 16px;
    }
    .form-header .header-icon {
      width: 56px; height: 56px; border-radius: 16px;
      display: flex; align-items: center; justify-content: center;
      font-size: 1.8rem; background: rgba(255,255,255,.25); flex-shrink:0;
    }
    .form-header h3 { font-size: 1.4rem; font-weight: 800; margin: 0; color: #fff; }
    .form-header p  { margin: 0; font-size: .85rem; color: rgba(255,255,255,.8); }

    .fh-tramite  { background: linear-gradient(135deg,#1565c0,#0d47a1); }
    .fh-consulta { background: linear-gradient(135deg,#00897b,#00695c); }
    .fh-pago     { background: linear-gradient(135deg,#2e7d32,#1b5e20); }
    .fh-reclamo  { background: linear-gradient(135deg,#c62828,#b71c1c); }

    .form-body { padding: 32px; }

    /* Pasos */
    .steps-bar { display:flex; gap:0; margin-bottom:28px; }
    .step {
      flex:1; padding:10px; text-align:center; font-size:.78rem; font-weight:600;
      color: #aaa; border-bottom: 3px solid #e0e0e0; transition: all .3s;
    }
    .step.active { color: var(--step-color,#1565c0); border-color: var(--step-color,#1565c0); }
    .step.done   { color: #aaa; border-color: #bbb; }

    /* Inputs */
    .form-control, .form-select {
      border-radius: 12px; border: 2px solid #e8e8e8;
      padding: 12px 16px; font-size: .92rem;
      transition: border-color .2s, box-shadow .2s;
    }
    .form-control:focus, .form-select:focus {
      border-color: var(--focus-color,#1565c0);
      box-shadow: 0 0 0 3px rgba(21,101,192,.12);
    }
    .form-label { font-weight: 600; font-size: .88rem; color: #444; margin-bottom: 6px; }

    /* Métodos de pago */
    .pago-method {
      border: 2px solid #e8e8e8; border-radius: 14px; padding: 14px 16px;
      cursor: pointer; transition: all .2s; display: flex; align-items: center; gap: 12px;
    }
    .pago-method:hover { border-color: #2e7d32; background: #f1f8e9; }
    .pago-method input[type=radio] { accent-color: #2e7d32; width:18px; height:18px; }
    .pago-method.selected { border-color: #2e7d32; background: #e8f5e9; }
    .pago-method .pm-logo {
      width: 48px; height: 32px; border-radius: 6px; object-fit: contain;
      background: #fff; display:flex; align-items:center; justify-content:center;
      font-size: .7rem; font-weight:800; flex-shrink:0; padding:2px;
    }
    .pm-yape   { background: #6a0dad; color:#fff; }
    .pm-plin   { background: #00a650; color:#fff; }
    .pm-bcp    { background: #004fa0; color:#fff; }
    .pm-bbva   { background: #004481; color:#fff; }
    .pm-inter  { background: #ff6600; color:#fff; }
    .pm-nacion { background: #c8102e; color:#fff; }
    .pm-cash   { background: #555; color:#fff; }

    /* Urgencia reclamo */
    .urgencia-btn {
      border: 2px solid #e8e8e8; border-radius: 12px; padding: 12px 16px;
      cursor: pointer; transition: all .2s; text-align:center;
    }
    .urgencia-btn:hover { border-color: #c62828; }
    .urgencia-btn.sel-baja   { border-color: #2e7d32; background: #f1f8e9; }
    .urgencia-btn.sel-media  { border-color: #f57f17; background: #fff8e1; }
    .urgencia-btn.sel-alta   { border-color: #c62828; background: #ffebee; }

    /* Botones */
    .btn-enviar {
      border: none; border-radius: 14px; padding: 14px 32px;
      font-family:'Poppins',sans-serif; font-weight:700; font-size:1rem;
      cursor: pointer; transition: all .2s; color: #fff;
      display: flex; align-items: center; gap: 10px;
    }
    .btn-enviar:hover { transform: translateY(-2px); box-shadow: 0 8px 24px rgba(0,0,0,.25); color:#fff; }
    .btn-enviar:active{ transform: translateY(0); }
    .be-tramite  { background: linear-gradient(135deg,#1565c0,#0d47a1); }
    .be-consulta { background: linear-gradient(135deg,#00897b,#00695c); }
    .be-pago     { background: linear-gradient(135deg,#2e7d32,#1b5e20); }
    .be-reclamo  { background: linear-gradient(135deg,#c62828,#880e4f); }

    .btn-back {
      border: 2px solid rgba(255,255,255,.4); background: transparent;
      color: #fff; border-radius: 14px; padding: 10px 20px;
      font-weight:600; cursor:pointer; transition:.2s;
    }
    .btn-back:hover { background: rgba(255,255,255,.15); color:#fff; }

    /* Checklist tramite */
    .doc-check { display:flex; align-items:center; gap:10px; padding:10px 14px;
      border-radius:10px; background:#f5f5f5; margin-bottom:8px; }
    .doc-check input { accent-color: #1565c0; width:16px;height:16px; }

    /* Animacion entrada */
    @keyframes fadeUp {
      from { opacity:0; transform: translateY(30px); }
      to   { opacity:1; transform: translateY(0); }
    }
    .fade-up { animation: fadeUp .5s ease forwards; }
    .fade-up-delay { animation: fadeUp .5s .15s ease both; }
    .fade-up-delay2{ animation: fadeUp .5s .3s ease both; }

    /* Progress animado */
    .progress-ring { display:none; }
    .submitting .progress-ring { display:block; }
  </style>
</head>
<body id="page-body">

<!-- NAVBAR -->
<nav class="navbar navbar-dark">
  <div class="container">
    <a class="navbar-brand fw-bold d-flex align-items-center gap-2"
       href="${pageContext.request.contextPath}/index.jsp">
      <i class="bi bi-building fs-5"></i>
      <span>SAC — San Agustín de Cajas</span>
    </a>
    <a href="${pageContext.request.contextPath}/index.jsp"
       class="btn btn-sm btn-back">
      <i class="bi bi-arrow-left me-1"></i> Volver
    </a>
  </div>
</nav>

<!-- ══════ PANTALLA SELECTOR ══════ -->
<div id="selector-screen">
  <div class="fade-up">
    <h2>¿Qué deseas hacer hoy?</h2>
    <p>Selecciona el tipo de solicitud para continuar</p>
  </div>
  <div class="row g-3 w-100 fade-up-delay" style="max-width:860px;margin:0 auto">
    <div class="col-6 col-md-3">
      <a href="javascript:void(0)" class="tipo-card tc-tramite" onclick="seleccionarTipo('TRAMITE')">
        <span class="tipo-icon">📋</span>
        <div class="tipo-title">Trámite</div>
        <div class="tipo-desc">Gestiones, licencias y documentos municipales</div>
      </a>
    </div>
    <div class="col-6 col-md-3">
      <a href="javascript:void(0)" class="tipo-card tc-consulta" onclick="seleccionarTipo('CONSULTA')">
        <span class="tipo-icon">💬</span>
        <div class="tipo-title">Consulta</div>
        <div class="tipo-desc">Preguntas, información y orientación ciudadana</div>
      </a>
    </div>
    <div class="col-6 col-md-3">
      <a href="javascript:void(0)" class="tipo-card tc-pago" onclick="seleccionarTipo('PAGO')">
        <span class="tipo-icon">💳</span>
        <div class="tipo-title">Pago</div>
        <div class="tipo-desc">Tributos, arbitrios y servicios municipales</div>
      </a>
    </div>
    <div class="col-6 col-md-3">
      <a href="javascript:void(0)" class="tipo-card tc-reclamo" onclick="seleccionarTipo('RECLAMO')">
        <span class="tipo-icon">⚠️</span>
        <div class="tipo-title">Reclamo</div>
        <div class="tipo-desc">Quejas, denuncias y problemas municipales</div>
      </a>
    </div>
  </div>
</div>

<!-- ══════ PANTALLA FORMULARIO ══════ -->
<div id="form-screen">
<form action="${pageContext.request.contextPath}/solicitud/registrar" method="post" id="main-form">
  <input type="hidden" name="tipo" id="campo-tipo">
  <input type="hidden" name="asunto" id="campo-asunto-final">
  <input type="hidden" name="descripcion" id="campo-desc-final">

  <div class="form-wrapper fade-up">

    <!-- Header dinámico -->
    <div class="form-header" id="form-header">
      <div class="header-icon" id="header-icon"></div>
      <div>
        <h3 id="header-title">Registrar Solicitud</h3>
        <p id="header-desc">Complete el formulario a continuación</p>
      </div>
    </div>

    <!-- Pasos -->
    <div class="steps-bar" id="steps-bar">
      <div class="step active" id="step1">① Tus datos</div>
      <div class="step" id="step2">② Detalle</div>
      <div class="step" id="step3">③ Enviar</div>
    </div>

    <div class="form-body">

      <c:if test="${not empty error}">
        <div class="alert alert-danger rounded-3">${error}</div>
      </c:if>

      <!-- PASO 1: Datos ciudadano -->
      <div id="paso1">
        <h6 class="fw-bold mb-3" style="color:#555">
          <i class="bi bi-person-fill me-2"></i>Tus datos personales
        </h6>
        <div class="row g-3">
          <div class="col-md-6">
            <label class="form-label">Nombre completo *</label>
            <input type="text" name="ciudadanoNombre" id="ciudadanoNombre"
                   class="form-control" required maxlength="100"
                   placeholder="Ej: Juan Pérez Ríos">
          </div>
          <div class="col-md-6">
            <label class="form-label">DNI *</label>
            <div class="input-group">
              <span class="input-group-text rounded-start-3" style="border:2px solid #e8e8e8;border-right:none">
                <i class="bi bi-credit-card-2-front"></i>
              </span>
              <input type="text" name="ciudadanoDni" class="form-control" required
                     pattern="\d{8}" maxlength="8" placeholder="12345678"
                     style="border-left:none;border-radius:0 12px 12px 0">
            </div>
          </div>
          <div class="col-md-6">
            <label class="form-label">Correo electrónico</label>
            <div class="input-group">
              <span class="input-group-text rounded-start-3" style="border:2px solid #e8e8e8;border-right:none">
                <i class="bi bi-envelope"></i>
              </span>
              <input type="email" name="ciudadanoCorreo" class="form-control" maxlength="100"
                     placeholder="tucorreo@gmail.com"
                     style="border-left:none;border-radius:0 12px 12px 0">
            </div>
          </div>
          <div class="col-md-6">
            <label class="form-label">Teléfono</label>
            <div class="input-group">
              <span class="input-group-text rounded-start-3" style="border:2px solid #e8e8e8;border-right:none">
                <i class="bi bi-telephone"></i>
              </span>
              <input type="text" name="ciudadanoTelefono" class="form-control" maxlength="15"
                     placeholder="987654321"
                     style="border-left:none;border-radius:0 12px 12px 0">
            </div>
          </div>
        </div>
        <div class="d-flex justify-content-end mt-4">
          <button type="button" class="btn-enviar" id="btn-paso1" onclick="irPaso(2)">
            Continuar <i class="bi bi-arrow-right"></i>
          </button>
        </div>
      </div>

      <!-- PASO 2: Detalle según tipo -->
      <div id="paso2" style="display:none">

        <!-- TRAMITE -->
        <div id="detalle-TRAMITE" class="detalle-tipo" style="display:none">
          <div class="alert rounded-3 mb-4"
               style="background:#e3f2fd;border:1.5px solid #90caf9;color:#0d47a1">
            <i class="bi bi-info-circle-fill me-2"></i>
            Los trámites municipales se resuelven en <strong>3 a 5 días hábiles</strong>.
            Asegúrate de tener tus documentos listos.
          </div>
          <div class="mb-3">
            <label class="form-label">Tipo de trámite *</label>
            <select class="form-select" id="asunto-tramite">
              <option value="">-- Seleccione el trámite --</option>
              <optgroup label="Licencias">
                <option>Licencia de funcionamiento</option>
                <option>Licencia de construcción</option>
                <option>Licencia de demolición</option>
                <option>Autorización de anuncios</option>
              </optgroup>
              <optgroup label="Certificados">
                <option>Certificado de residencia</option>
                <option>Certificado de posesión</option>
                <option>Certificado de no adeudo</option>
              </optgroup>
              <optgroup label="Otros trámites">
                <option>Partida de nacimiento</option>
                <option>Partida de matrimonio</option>
                <option>Inscripción de defunción</option>
                <option>Otro trámite</option>
              </optgroup>
            </select>
          </div>
          <div class="mb-3">
            <label class="form-label">Descripción / detalles adicionales *</label>
            <textarea id="desc-tramite" class="form-control" rows="4" maxlength="2000"
                      placeholder="Describe tu trámite, indica si tienes documentación de respaldo..."></textarea>
          </div>
          <div class="mb-3">
            <label class="form-label">¿Tienes estos documentos listos? <small class="text-muted">(opcional)</small></label>
            <div class="doc-check"><input type="checkbox"><span>DNI vigente</span></div>
            <div class="doc-check"><input type="checkbox"><span>Formulario de solicitud</span></div>
            <div class="doc-check"><input type="checkbox"><span>Comprobante de pago de tasas</span></div>
            <div class="doc-check"><input type="checkbox"><span>Documentación de respaldo</span></div>
          </div>
        </div>

        <!-- CONSULTA -->
        <div id="detalle-CONSULTA" class="detalle-tipo" style="display:none">
          <div class="alert rounded-3 mb-4"
               style="background:#e0f2f1;border:1.5px solid #80cbc4;color:#004d40">
            <i class="bi bi-chat-dots-fill me-2"></i>
            Las consultas son respondidas en <strong>1 a 2 días hábiles</strong>.
            Sé lo más específico posible.
          </div>
          <div class="mb-3">
            <label class="form-label">Área de tu consulta *</label>
            <div class="row g-2" id="area-consulta">
              <c:forEach var="area" items="${['Obras y urbanismo','Rentas y tributos','Servicios públicos','Medio ambiente','Serenazgo','Registro civil','Desarrollo social','Otra área']}">
                <div class="col-6 col-md-4">
                  <div class="area-btn" onclick="selArea(this,'${area}')"
                       style="border:2px solid #e8e8e8;border-radius:12px;padding:12px;text-align:center;cursor:pointer;font-size:.85rem;transition:.2s">
                    ${area}
                  </div>
                </div>
              </c:forEach>
            </div>
            <input type="hidden" id="asunto-consulta">
          </div>
          <div class="mb-3">
            <label class="form-label">¿Cuál es tu consulta? *</label>
            <textarea id="desc-consulta" class="form-control" rows="5" maxlength="2000"
                      placeholder="Escribe tu pregunta con el mayor detalle posible. Incluye referencias, fechas o documentos si los tienes..."></textarea>
          </div>
          <div class="mb-3">
            <label class="form-label">¿Cómo prefieres recibir la respuesta?</label>
            <div class="d-flex gap-2 flex-wrap">
              <label class="d-flex align-items-center gap-2 pago-method" style="cursor:pointer">
                <input type="radio" name="respuestaPor" value="correo" checked>
                <i class="bi bi-envelope-fill text-primary"></i> Por correo
              </label>
              <label class="d-flex align-items-center gap-2 pago-method" style="cursor:pointer">
                <input type="radio" name="respuestaPor" value="telefono">
                <i class="bi bi-telephone-fill text-success"></i> Por teléfono
              </label>
              <label class="d-flex align-items-center gap-2 pago-method" style="cursor:pointer">
                <input type="radio" name="respuestaPor" value="presencial">
                <i class="bi bi-building-fill text-warning"></i> Presencial
              </label>
            </div>
          </div>
        </div>

        <!-- PAGO -->
        <div id="detalle-PAGO" class="detalle-tipo" style="display:none">
          <div class="alert rounded-3 mb-4"
               style="background:#e8f5e9;border:1.5px solid #a5d6a7;color:#1b5e20">
            <i class="bi bi-shield-check-fill me-2"></i>
            Tus pagos son procesados de forma <strong>segura y registrada</strong>.
            Guarda tu código de seguimiento como comprobante.
          </div>
          <div class="mb-3">
            <label class="form-label">Concepto de pago *</label>
            <select class="form-select" id="asunto-pago">
              <option value="">-- Seleccione el concepto --</option>
              <optgroup label="Tributos">
                <option>Impuesto predial — 1er trimestre</option>
                <option>Impuesto predial — 2do trimestre</option>
                <option>Impuesto predial — 3er trimestre</option>
                <option>Impuesto predial — 4to trimestre</option>
                <option>Impuesto predial — pago anual</option>
                <option>Alcabala</option>
              </optgroup>
              <optgroup label="Arbitrios">
                <option>Arbitrio de limpieza pública</option>
                <option>Arbitrio de parques y jardines</option>
                <option>Arbitrio de serenazgo</option>
              </optgroup>
              <optgroup label="Tasas">
                <option>Tasa por licencia de funcionamiento</option>
                <option>Tasa por licencia de construcción</option>
                <option>Tasa por certificado</option>
                <option>Otra tasa municipal</option>
              </optgroup>
            </select>
          </div>
          <div class="mb-4">
            <label class="form-label fw-bold">Método de pago *</label>
            <div class="row g-2">
              <div class="col-6 col-md-4">
                <label class="pago-method" onclick="selPago(this)">
                  <input type="radio" name="metodoPago" value="Yape" required>
                  <img src="${pageContext.request.contextPath}/img/pagos/yape.svg" style="height:32px;border-radius:6px">
                  <div><div class="fw-semibold small">Yape</div><div style="font-size:.72rem;color:#888">BCP digital</div></div>
                </label>
              </div>
              <div class="col-6 col-md-4">
                <label class="pago-method" onclick="selPago(this)">
                  <input type="radio" name="metodoPago" value="Plin">
                  <img src="${pageContext.request.contextPath}/img/pagos/plin.svg" style="height:32px;border-radius:6px">
                  <div><div class="fw-semibold small">Plin</div><div style="font-size:.72rem;color:#888">BBVA / Interbank</div></div>
                </label>
              </div>
              <div class="col-6 col-md-4">
                <label class="pago-method" onclick="selPago(this)">
                  <input type="radio" name="metodoPago" value="BCP">
                  <img src="${pageContext.request.contextPath}/img/pagos/bcp.svg" style="height:32px;border-radius:6px">
                  <div><div class="fw-semibold small">BCP</div><div style="font-size:.72rem;color:#888">Banco de Crédito</div></div>
                </label>
              </div>
              <div class="col-6 col-md-4">
                <label class="pago-method" onclick="selPago(this)">
                  <input type="radio" name="metodoPago" value="BBVA">
                  <img src="${pageContext.request.contextPath}/img/pagos/bbva.svg" style="height:32px;border-radius:6px">
                  <div><div class="fw-semibold small">BBVA</div><div style="font-size:.72rem;color:#888">Continental</div></div>
                </label>
              </div>
              <div class="col-6 col-md-4">
                <label class="pago-method" onclick="selPago(this)">
                  <input type="radio" name="metodoPago" value="Interbank">
                  <img src="${pageContext.request.contextPath}/img/pagos/interbank.svg" style="height:32px;border-radius:6px">
                  <div><div class="fw-semibold small">Interbank</div><div style="font-size:.72rem;color:#888">Interbank</div></div>
                </label>
              </div>
              <div class="col-6 col-md-4">
                <label class="pago-method" onclick="selPago(this)">
                  <input type="radio" name="metodoPago" value="Banco de la Nación">
                  <img src="${pageContext.request.contextPath}/img/pagos/nacion.svg" style="height:32px;border-radius:6px">
                  <div><div class="fw-semibold small">Bco. Nación</div><div style="font-size:.72rem;color:#888">Banco de la Nación</div></div>
                </label>
              </div>
              <div class="col-6 col-md-4">
                <label class="pago-method" onclick="selPago(this)">
                  <input type="radio" name="metodoPago" value="Efectivo en caja">
                  <img src="${pageContext.request.contextPath}/img/pagos/cash.svg" style="height:32px;border-radius:6px">
                  <div><div class="fw-semibold small">Caja municipal</div><div style="font-size:.72rem;color:#888">Pago presencial</div></div>
                </label>
              </div>
            </div>
          </div>
          <div class="mb-3">
            <label class="form-label">Número de operación / referencia <small class="text-muted">(si ya pagó)</small></label>
            <input type="text" id="desc-pago" class="form-control"
                   placeholder="Ej: Operación N° 123456 — Yape — S/ 85.00">
          </div>
        </div>

        <!-- RECLAMO -->
        <div id="detalle-RECLAMO" class="detalle-tipo" style="display:none">
          <div class="alert rounded-3 mb-4"
               style="background:#ffebee;border:1.5px solid #ef9a9a;color:#b71c1c">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>
            Tienes derecho a una respuesta en <strong>máximo 15 días hábiles</strong>
            según la Ley N° 27444 (LPAG). Tu reclamo es registrado y trazable.
          </div>
          <div class="mb-3">
            <label class="form-label">Área responsable *</label>
            <select class="form-select" id="asunto-reclamo">
              <option value="">-- ¿A qué área va dirigido? --</option>
              <option>Obras públicas — daño en vía pública</option>
              <option>Limpieza — acumulación de basura</option>
              <option>Serenazgo — falta de seguridad</option>
              <option>Rentas — cobro indebido</option>
              <option>Atención al ciudadano — mal trato</option>
              <option>Medio ambiente — contaminación</option>
              <option>Agua y saneamiento — fuga o corte</option>
              <option>Alumbrado público — falla eléctrica</option>
              <option>Otro reclamo</option>
            </select>
          </div>
          <div class="mb-3">
            <label class="form-label">Nivel de urgencia *</label>
            <div class="row g-2" id="urgencia-row">
              <div class="col-4">
                <div class="urgencia-btn" onclick="selUrgencia(this,'baja')"
                     style="border-color:#2e7d32;background:#f1f8e9">
                  <div style="font-size:1.5rem">🟢</div>
                  <div class="fw-semibold small">Baja</div>
                  <div style="font-size:.72rem;color:#888">No es urgente</div>
                </div>
              </div>
              <div class="col-4">
                <div class="urgencia-btn" onclick="selUrgencia(this,'media')">
                  <div style="font-size:1.5rem">🟡</div>
                  <div class="fw-semibold small">Media</div>
                  <div style="font-size:.72rem;color:#888">Requiere atención</div>
                </div>
              </div>
              <div class="col-4">
                <div class="urgencia-btn" onclick="selUrgencia(this,'alta')">
                  <div style="font-size:1.5rem">🔴</div>
                  <div class="fw-semibold small">Alta</div>
                  <div style="font-size:.72rem;color:#888">Urgente</div>
                </div>
              </div>
            </div>
            <input type="hidden" name="urgencia" id="campo-urgencia" value="baja">
          </div>
          <div class="mb-3">
            <label class="form-label">Descripción del problema *</label>
            <textarea id="desc-reclamo" class="form-control" rows="5" maxlength="2000"
                      placeholder="Describe el problema con detalle: ¿qué ocurrió?, ¿cuándo?, ¿dónde? Incluye dirección exacta si aplica..."></textarea>
          </div>
          <div class="mb-3">
            <label class="form-label">¿Tienes evidencia? <small class="text-muted">(fotos, videos, documentos)</small></label>
            <div class="form-control d-flex align-items-center gap-2"
                 style="cursor:pointer;background:#fafafa;border-style:dashed">
              <i class="bi bi-paperclip text-muted"></i>
              <span class="text-muted small">Menciona en la descripción si tienes evidencia para adjuntarla presencialmente</span>
            </div>
          </div>
        </div>

        <div class="d-flex justify-content-between mt-4">
          <button type="button" class="btn btn-outline-secondary rounded-pill px-4"
                  onclick="irPaso(1)">
            <i class="bi bi-arrow-left me-1"></i> Atrás
          </button>
          <button type="button" class="btn-enviar" id="btn-paso2" onclick="irPaso(3)">
            Revisar solicitud <i class="bi bi-arrow-right"></i>
          </button>
        </div>
      </div>

      <!-- PASO 3: Resumen + Enviar -->
      <div id="paso3" style="display:none">
        <h6 class="fw-bold mb-3" style="color:#555">
          <i class="bi bi-check2-circle me-2"></i>Revisa tu solicitud antes de enviar
        </h6>
        <div id="resumen-box"
             style="background:#f8f9fa;border-radius:14px;padding:20px;border:1.5px solid #e8e8e8;margin-bottom:20px">
        </div>
        <div class="d-flex gap-3 flex-wrap justify-content-between align-items-center">
          <button type="button" class="btn btn-outline-secondary rounded-pill px-4"
                  onclick="irPaso(2)">
            <i class="bi bi-pencil me-1"></i> Editar
          </button>
          <button type="button" class="btn-enviar" id="btn-submit" onclick="enviarFormulario()">
            <i class="bi bi-send-fill"></i> Enviar solicitud
          </button>
        </div>
      </div>

    </div><!-- /form-body -->
  </div><!-- /form-wrapper -->
</form>
</div><!-- /form-screen -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  const ctx  = '${pageContext.request.contextPath}';
  let tipoActual = '';

  const config = {
    TRAMITE:  { icon:'📋', title:'Registrar Trámite',   desc:'Gestiones y documentos municipales',      header:'fh-tramite',  btn:'be-tramite',  step:'#1565c0', bodyClass:'tipo-TRAMITE'  },
    CONSULTA: { icon:'💬', title:'Registrar Consulta',  desc:'Preguntas e información ciudadana',       header:'fh-consulta', btn:'be-consulta', step:'#00897b', bodyClass:'tipo-CONSULTA' },
    PAGO:     { icon:'💳', title:'Registrar Pago',      desc:'Tributos, arbitrios y tasas municipales', header:'fh-pago',     btn:'be-pago',     step:'#2e7d32', bodyClass:'tipo-PAGO'     },
    RECLAMO:  { icon:'⚠️', title:'Registrar Reclamo',  desc:'Quejas y denuncias ciudadanas',           header:'fh-reclamo',  btn:'be-reclamo',  step:'#c62828', bodyClass:'tipo-RECLAMO'  }
  };

  function seleccionarTipo(tipo) {
    tipoActual = tipo;
    const c = config[tipo];
    document.getElementById('campo-tipo').value = tipo;
    document.getElementById('page-body').className = c.bodyClass;

    // Header
    document.getElementById('form-header').className = 'form-header ' + c.header;
    document.getElementById('header-icon').textContent = c.icon;
    document.getElementById('header-title').textContent = c.title;
    document.getElementById('header-desc').textContent = c.desc;

    // Botones color
    document.querySelectorAll('.btn-enviar').forEach(b => {
      b.className = 'btn-enviar ' + c.btn;
    });

    // Steps color
    document.documentElement.style.setProperty('--step-color', c.step);
    document.documentElement.style.setProperty('--focus-color', c.step);

    // Mostrar detalle del tipo
    document.querySelectorAll('.detalle-tipo').forEach(d => d.style.display = 'none');
    document.getElementById('detalle-' + tipo).style.display = 'block';

    // Cambiar pantalla
    document.getElementById('selector-screen').style.display = 'none';
    const fs = document.getElementById('form-screen');
    fs.style.display = 'block';
    fs.classList.add('fade-up');

    irPaso(1);
  }

  function irPaso(n) {
    document.querySelectorAll('[id^="paso"]').forEach(p => p.style.display = 'none');
    document.getElementById('paso' + n).style.display = 'block';
    // Steps
    for (let i=1;i<=3;i++) {
      const s = document.getElementById('step'+i);
      s.classList.remove('active','done');
      if (i < n) s.classList.add('done');
      else if (i == n) s.classList.add('active');
    }
    if (n === 3) generarResumen();
  }

  function generarResumen() {
    const nombre = document.getElementById('ciudadanoNombre').value || '—';
    const c = config[tipoActual];
    let asunto = getAsunto();
    let desc   = getDesc();

    document.getElementById('resumen-box').innerHTML = `
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:14px">
        <div>
          <div style="font-size:.72rem;color:#888;text-transform:uppercase;font-weight:600">Tipo</div>
          <div style="font-weight:800;font-size:1rem">${c.icon} ${tipoActual}</div>
        </div>
        <div>
          <div style="font-size:.72rem;color:#888;text-transform:uppercase;font-weight:600">Ciudadano</div>
          <div style="font-weight:700">${nombre}</div>
        </div>
        <div style="grid-column:1/-1">
          <div style="font-size:.72rem;color:#888;text-transform:uppercase;font-weight:600">Asunto</div>
          <div style="font-weight:600;color:#333">${asunto || '<span style="color:red">⚠ Por favor selecciona un asunto</span>'}</div>
        </div>
        <div style="grid-column:1/-1">
          <div style="font-size:.72rem;color:#888;text-transform:uppercase;font-weight:600">Descripción</div>
          <div style="font-size:.88rem;color:#555">${desc || '<span style="color:#aaa">Sin descripción adicional</span>'}</div>
        </div>
      </div>`;
  }

  function getAsunto() {
    if (tipoActual === 'TRAMITE')  return document.getElementById('asunto-tramite').value;
    if (tipoActual === 'CONSULTA') return document.getElementById('asunto-consulta').value;
    if (tipoActual === 'PAGO')     return document.getElementById('asunto-pago').value;
    if (tipoActual === 'RECLAMO')  return document.getElementById('asunto-reclamo').value;
    return '';
  }

  function getDesc() {
    if (tipoActual === 'TRAMITE')  return document.getElementById('desc-tramite').value;
    if (tipoActual === 'CONSULTA') return document.getElementById('desc-consulta').value;
    if (tipoActual === 'PAGO') {
      const metodo = document.querySelector('input[name="metodoPago"]:checked');
      const ref    = document.getElementById('desc-pago').value;
      return (metodo ? 'Método: ' + metodo.value : '') + (ref ? ' — ' + ref : '');
    }
    if (tipoActual === 'RECLAMO')  return document.getElementById('desc-reclamo').value;
    return '';
  }

  function enviarFormulario() {
    // Validar paso 1
    const nombre = document.getElementById('ciudadanoNombre').value.trim();
    const dni    = document.querySelector('[name="ciudadanoDni"]').value.trim();
    if (!nombre || !dni || dni.length !== 8) {
      alert('Por favor completa tu nombre completo y DNI (8 dígitos).');
      irPaso(1); return;
    }
    // Obtener asunto y descripción del tipo activo
    const asunto = getAsunto();
    const desc   = getDesc();
    if (!asunto) {
      alert('Por favor selecciona un asunto para tu ' + tipoActual.toLowerCase() + '.');
      irPaso(2); return;
    }
    if (!desc && tipoActual !== 'PAGO') {
      alert('Por favor escribe una descripción.');
      irPaso(2); return;
    }
    // Copiar a campos maestros ocultos
    document.getElementById('campo-asunto-final').value = asunto;
    document.getElementById('campo-desc-final').value   = desc;
    // Enviar
    document.getElementById('main-form').submit();
  }

  // Área consulta
  function selArea(el, area) {
    document.querySelectorAll('.area-btn').forEach(b => {
      b.style.borderColor = '#e8e8e8'; b.style.background = '';
    });
    el.style.borderColor = '#00897b'; el.style.background = '#e0f2f1';
    document.getElementById('asunto-consulta').value = area;
  }

  // Método de pago
  function selPago(el) {
    document.querySelectorAll('.pago-method').forEach(b => b.classList.remove('selected'));
    el.classList.add('selected');
  }

  // Urgencia reclamo
  function selUrgencia(el, nivel) {
    document.querySelectorAll('.urgencia-btn').forEach(b => {
      b.classList.remove('sel-baja','sel-media','sel-alta');
    });
    el.classList.add('sel-' + nivel);
    document.getElementById('campo-urgencia').value = nivel;
  }

  // Auto-detectar tipo desde URL
  const urlTipo = new URLSearchParams(location.search).get('tipo');
  if (urlTipo && config[urlTipo]) seleccionarTipo(urlTipo);
</script>
</body>
</html>
