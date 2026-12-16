<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SAC - Municipalidad de San Agustín de Cajas</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <style>
    :root { --sac-dark: #1a3a5c; --sac-blue: #2e86c1; }

    body {
      background-image: url('${pageContext.request.contextPath}/img/san_agustin.png');
      background-size: cover; background-position: center;
      background-attachment: fixed; min-height: 100vh;
    }
    body::before {
      content: ''; position: fixed; inset: 0;
      background: rgba(0,0,0,.52); z-index: 0;
    }
    nav, section, .container, footer { position: relative; z-index: 1; }

    /* NAVBAR */
    .navbar { background: rgba(10,25,47,.88) !important; backdrop-filter: blur(6px); }

    /* HERO */
    .hero { padding: 70px 0 50px; color: #fff; text-align: center; }
    .hero .badge-muni {
      background: rgba(255,255,255,.18); color: #fff;
      border: 1px solid rgba(255,255,255,.35);
      border-radius: 20px; padding: 5px 16px; font-size: .82rem;
      display: inline-block; margin-bottom: 14px; backdrop-filter: blur(4px);
    }
    .hero h1 { font-size: 2.4rem; font-weight: 800; text-shadow: 0 2px 10px rgba(0,0,0,.4); }
    .hero p  { font-size: 1.05rem; opacity: .88; }

    /* CARDS principales */
    .main-card {
      background: rgba(255,255,255,.95);
      border-radius: 18px; border: none;
      box-shadow: 0 8px 32px rgba(0,0,0,.18);
    }
    .main-card .card-header {
      border-radius: 18px 18px 0 0 !important;
      font-weight: 600; border: none;
    }

    /* Tipo solicitud */
    .tipo-btn {
      background: #fff; border: 2px solid #dee2e6;
      border-radius: 14px; padding: 18px 10px;
      text-align: center; cursor: pointer;
      text-decoration: none; color: #333;
      transition: all .2s; display: block;
    }
    .tipo-btn:hover { border-color: var(--sac-blue); transform: translateY(-4px); box-shadow: 0 6px 18px rgba(46,134,193,.2); }
    .tipo-btn i { font-size: 2rem; }

    /* Info cards */
    .info-card {
      background: rgba(255,255,255,.92);
      border-radius: 14px; padding: 18px;
      box-shadow: 0 4px 16px rgba(0,0,0,.12);
    }

    /* ═══ WHATSAPP CHAT BOT ═══ */
    #wa-btn {
      position: fixed; bottom: 28px; right: 28px; z-index: 9999;
      width: 58px; height: 58px; border-radius: 50%;
      background: #25d366; color: #fff; border: none;
      font-size: 1.7rem; box-shadow: 0 4px 18px rgba(37,211,102,.55);
      cursor: pointer; transition: transform .2s;
      display: flex; align-items: center; justify-content: center;
    }
    #wa-btn:hover { transform: scale(1.1); }
    #wa-bubble {
      position: fixed; bottom: 100px; right: 24px; z-index: 9998;
      width: 320px; display: none;
      border-radius: 18px; overflow: hidden;
      box-shadow: 0 8px 32px rgba(0,0,0,.22);
    }
    #wa-bubble .wa-header {
      background: #075e54; color: #fff; padding: 14px 16px;
      display: flex; align-items: center; gap: 10px;
    }
    #wa-bubble .wa-header .avatar {
      width: 40px; height: 40px; border-radius: 50%;
      background: #25d366; display: flex; align-items: center; justify-content: center;
      font-size: 1.3rem;
    }
    #wa-bubble .wa-header .info small { opacity: .75; font-size: .72rem; }
    #wa-bubble .wa-body {
      background: #ece5dd; padding: 14px;
      max-height: 320px; overflow-y: auto;
    }
    .wa-msg-bot {
      background: #fff; border-radius: 0 12px 12px 12px;
      padding: 10px 14px; margin-bottom: 10px; font-size: .88rem;
      box-shadow: 0 1px 4px rgba(0,0,0,.1); max-width: 85%;
    }
    .wa-msg-bot .time { font-size: .68rem; color: #aaa; text-align: right; margin-top: 4px; }
    .wa-preguntas { display: flex; flex-direction: column; gap: 6px; margin-top: 6px; }
    .wa-pregunta-btn {
      background: #fff; border: 1.5px solid #25d366; border-radius: 20px;
      padding: 7px 14px; font-size: .82rem; cursor: pointer; text-align: left;
      color: #075e54; font-weight: 500; transition: background .15s;
    }
    .wa-pregunta-btn:hover { background: #e8f5e9; }
    #wa-bubble .wa-footer {
      background: #f0f0f0; padding: 10px 12px;
      display: flex; gap: 8px; align-items: center;
    }
    #wa-footer-link {
      flex: 1; background: #fff; border-radius: 20px;
      padding: 8px 14px; font-size: .82rem; border: none;
      color: #075e54; font-weight: 500;
      text-decoration: none; text-align: center;
    }
    #wa-footer-link:hover { background: #25d366; color: #fff; }
  </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark navbar-expand-lg">
  <div class="container">
    <a class="navbar-brand fw-bold d-flex align-items-center gap-2"
       href="${pageContext.request.contextPath}/index.jsp">
      <i class="bi bi-building fs-4"></i>
      <div>
        <div style="font-size:.95rem;line-height:1.1">SAC — San Agustín de Cajas</div>
        <div style="font-size:.65rem;opacity:.6;font-weight:400">Sistema de Atención Ciudadana</div>
      </div>
    </a>
    <div class="d-flex align-items-center gap-2">
      <c:choose>
        <c:when test="${not empty sessionScope.usuario}">
          <span class="text-light small me-2">
            <i class="bi bi-person-circle"></i> ${sessionScope.usuario.nombreCompleto}
          </span>
          <a href="${pageContext.request.contextPath}/auth/logout"
             class="btn btn-outline-light btn-sm rounded-pill">
            <i class="bi bi-box-arrow-right"></i> Salir
          </a>
        </c:when>
        <c:otherwise>
          <a href="${pageContext.request.contextPath}/login.jsp"
             class="btn btn-outline-light btn-sm rounded-pill">
            <i class="bi bi-lock"></i> Acceso Personal
          </a>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</nav>

<!-- HERO -->
<section class="hero">
  <div class="container">
    <div class="badge-muni">
      <i class="bi bi-shield-check me-1"></i> Municipalidad Distrital de San Agustín de Cajas
    </div>
    <h1><i class="bi bi-people-fill me-2"></i>Sistema de Atención Ciudadana</h1>
    <p>Registra, consulta y da seguimiento a tus solicitudes de manera rápida y transparente.</p>
    <div class="d-flex justify-content-center gap-3 flex-wrap mt-3">
      <span class="badge bg-success px-3 py-2"><i class="bi bi-clock me-1"></i>Atención: Lun–Vie 8am–5pm</span>
      <span class="badge bg-primary px-3 py-2"><i class="bi bi-telephone me-1"></i>(064) 123-456</span>
      <span class="badge bg-warning text-dark px-3 py-2"><i class="bi bi-geo-alt me-1"></i>Jr. Lima s/n, San Agustín de Cajas</span>
    </div>
  </div>
</section>

<div class="container pb-5">

  <!-- ALERTAS -->
  <c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show rounded-3">
      <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>
  <c:if test="${not empty mensaje}">
    <div class="alert alert-success alert-dismissible fade show rounded-3">
      <i class="bi bi-check-circle-fill me-2"></i>${mensaje}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <!-- FILA PRINCIPAL -->
  <div class="row g-4 mb-4">

    <!-- Consultar -->
    <div class="col-md-5">
      <div class="main-card card h-100">
        <div class="card-header bg-primary text-white">
          <i class="bi bi-search me-2"></i>Consultar estado de solicitud
        </div>
        <div class="card-body d-flex flex-column justify-content-center p-4">
          <p class="text-muted mb-3">Ingresa tu código para ver en qué estado está tu solicitud.</p>
          <form action="${pageContext.request.contextPath}/seguimiento/buscar" method="get">
            <label class="form-label fw-semibold">Código de seguimiento</label>
            <div class="input-group input-group-lg">
              <span class="input-group-text bg-primary text-white border-0">
                <i class="bi bi-upc-scan"></i>
              </span>
              <input type="text" name="codigo" class="form-control border-primary"
                     placeholder="SAC-20241207-0001" required>
              <button class="btn btn-primary" type="submit">
                <i class="bi bi-arrow-right-circle"></i>
              </button>
            </div>
            <small class="text-muted mt-2 d-block">
              <i class="bi bi-info-circle"></i> El código fue enviado al registrar tu solicitud.
            </small>
          </form>
        </div>
      </div>
    </div>

    <!-- Nueva solicitud -->
    <div class="col-md-7">
      <div class="main-card card h-100">
        <div class="card-header bg-success text-white">
          <i class="bi bi-plus-circle me-2"></i>Registrar nueva solicitud
        </div>
        <div class="card-body p-4">
          <p class="text-muted mb-3">Selecciona el tipo de solicitud que deseas presentar:</p>
          <div class="row g-3">
            <div class="col-6">
              <a href="${pageContext.request.contextPath}/views/registrar_solicitud.jsp?tipo=TRAMITE"
                 class="tipo-btn">
                <i class="bi bi-file-earmark-text text-primary"></i>
                <div class="fw-bold mt-2">Trámite</div>
                <small class="text-muted">Gestiones y documentos</small>
              </a>
            </div>
            <div class="col-6">
              <a href="${pageContext.request.contextPath}/views/registrar_solicitud.jsp?tipo=CONSULTA"
                 class="tipo-btn">
                <i class="bi bi-question-circle text-info"></i>
                <div class="fw-bold mt-2">Consulta</div>
                <small class="text-muted">Preguntas e información</small>
              </a>
            </div>
            <div class="col-6">
              <a href="${pageContext.request.contextPath}/views/registrar_solicitud.jsp?tipo=PAGO"
                 class="tipo-btn">
                <i class="bi bi-cash-coin text-success"></i>
                <div class="fw-bold mt-2">Pago</div>
                <small class="text-muted">Tributos y servicios</small>
              </a>
            </div>
            <div class="col-6">
              <a href="${pageContext.request.contextPath}/views/registrar_solicitud.jsp?tipo=RECLAMO"
                 class="tipo-btn">
                <i class="bi bi-exclamation-triangle text-danger"></i>
                <div class="fw-bold mt-2">Reclamo</div>
                <small class="text-muted">Quejas y denuncias</small>
              </a>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- FILA INFO + ENCUESTA -->
  <div class="row g-4 mb-4">

    <!-- Encuesta -->
    <div class="col-md-4">
      <div class="main-card card h-100">
        <div class="card-header bg-warning text-dark">
          <i class="bi bi-star-fill me-2"></i>Calificar atención
        </div>
        <div class="card-body p-4">
          <p class="text-muted small">¿Resolvimos tu solicitud? Danos tu opinión.</p>
          <form action="${pageContext.request.contextPath}/encuesta/form" method="get">
            <label class="form-label small fw-semibold">Código de seguimiento</label>
            <input type="text" name="codigo" class="form-control mb-3"
                   placeholder="SAC-YYYYMMDD-XXXX" required>
            <button class="btn btn-warning w-100 rounded-pill fw-semibold" type="submit">
              <i class="bi bi-emoji-smile me-1"></i> Ir a la encuesta
            </button>
          </form>
        </div>
      </div>
    </div>

    <!-- Servicios -->
    <div class="col-md-4">
      <div class="info-card h-100">
        <h6 class="fw-bold mb-3" style="color:var(--sac-dark)">
          <i class="bi bi-grid-fill me-2 text-primary"></i>Servicios municipales
        </h6>
        <div class="d-flex flex-column gap-2">
          <div class="d-flex align-items-center gap-2 p-2 rounded-2" style="background:#e8f4fd">
            <i class="bi bi-house-fill text-primary fs-5"></i>
            <span class="small">Licencias de construcción</span>
          </div>
          <div class="d-flex align-items-center gap-2 p-2 rounded-2" style="background:#e8f8e8">
            <i class="bi bi-leaf-fill text-success fs-5"></i>
            <span class="small">Áreas verdes y medio ambiente</span>
          </div>
          <div class="d-flex align-items-center gap-2 p-2 rounded-2" style="background:#fff3cd">
            <i class="bi bi-cash-stack text-warning fs-5"></i>
            <span class="small">Pago de tributos y arbitrios</span>
          </div>
          <div class="d-flex align-items-center gap-2 p-2 rounded-2" style="background:#fde8e8">
            <i class="bi bi-shield-fill text-danger fs-5"></i>
            <span class="small">Serenazgo y seguridad ciudadana</span>
          </div>
          <div class="d-flex align-items-center gap-2 p-2 rounded-2" style="background:#f3e8fd">
            <i class="bi bi-person-vcard-fill text-purple fs-5" style="color:#8e44ad"></i>
            <span class="small">Registro civil y partidas</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Horarios / contacto -->
    <div class="col-md-4">
      <div class="info-card h-100">
        <h6 class="fw-bold mb-3" style="color:var(--sac-dark)">
          <i class="bi bi-clock-fill me-2 text-primary"></i>Horarios y contacto
        </h6>
        <table class="table table-sm table-borderless mb-3">
          <tr><td class="fw-semibold small">Lunes – Viernes</td><td class="small">8:00 am – 1:00 pm</td></tr>
          <tr><td class="fw-semibold small"></td><td class="small">2:00 pm – 5:00 pm</td></tr>
          <tr><td class="fw-semibold small">Sábado</td><td class="small">8:00 am – 12:00 pm</td></tr>
          <tr><td class="fw-semibold small">Domingo</td><td class="small text-muted">Cerrado</td></tr>
        </table>
        <div class="d-flex flex-column gap-2">
          <a href="tel:+51064123456" class="d-flex align-items-center gap-2 text-decoration-none text-dark">
            <i class="bi bi-telephone-fill text-success fs-5"></i>
            <span class="small">(064) 123-456</span>
          </a>
          <a href="mailto:atencion@munisanagustin.gob.pe"
             class="d-flex align-items-center gap-2 text-decoration-none text-dark">
            <i class="bi bi-envelope-fill text-primary fs-5"></i>
            <span class="small">atencion@munisanagustin.gob.pe</span>
          </a>
          <div class="d-flex align-items-center gap-2">
            <i class="bi bi-geo-alt-fill text-danger fs-5"></i>
            <span class="small">Jr. Lima s/n, San Agustín de Cajas, Junín</span>
          </div>
        </div>
      </div>
    </div>
  </div>

</div>

<footer class="text-center py-3" style="position:relative;z-index:1;background:rgba(0,0,0,.55);color:rgba(255,255,255,.65)">
  <small>&copy; 2024 Municipalidad Distrital de San Agustín de Cajas — SAC v1.0</small>
</footer>

<!-- ═══════════ BOTÓN WHATSAPP ═══════════ -->
<button id="wa-btn" onclick="toggleWA()" title="Asistente por WhatsApp">
  <i class="bi bi-whatsapp"></i>
</button>

<!-- BURBUJA DE CHAT -->
<div id="wa-bubble">
  <div class="wa-header">
    <div class="avatar"><i class="bi bi-headset"></i></div>
    <div class="info">
      <div class="fw-bold">Asistente SAC</div>
      <small>Municipalidad San Agustín de Cajas</small>
    </div>
    <button onclick="toggleWA()" class="btn-close btn-close-white ms-auto" style="font-size:.7rem"></button>
  </div>
  <div class="wa-body" id="wa-body">
    <div class="wa-msg-bot">
      👋 ¡Hola! Soy el asistente del SAC.<br>
      ¿En qué puedo ayudarte hoy?
      <div class="time">ahora</div>
    </div>
    <div class="wa-preguntas" id="wa-preguntas">
      <button class="wa-pregunta-btn" onclick="responder('tramite')">📄 ¿Cómo registro un trámite?</button>
      <button class="wa-pregunta-btn" onclick="responder('codigo')">🔍 ¿Dónde veo mi código de seguimiento?</button>
      <button class="wa-pregunta-btn" onclick="responder('estado')">📋 ¿Cuánto tarda mi solicitud?</button>
      <button class="wa-pregunta-btn" onclick="responder('pago')">💰 ¿Cómo pago mis tributos?</button>
      <button class="wa-pregunta-btn" onclick="responder('horario')">🕐 ¿Cuál es el horario de atención?</button>
      <button class="wa-pregunta-btn" onclick="responder('reclamo')">⚠️ Quiero presentar un reclamo</button>
      <button class="wa-pregunta-btn" onclick="responder('humano')">🧑 Hablar con una persona</button>
    </div>
  </div>
  <div class="wa-footer">
    <a id="wa-footer-link" href="https://wa.me/51933479498?text=Hola,%20necesito%20ayuda%20con%20el%20SAC"
       target="_blank" rel="noopener">
      <i class="bi bi-whatsapp me-1"></i> Abrir WhatsApp
    </a>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function toggleWA() {
    const b = document.getElementById('wa-bubble');
    b.style.display = b.style.display === 'block' ? 'none' : 'block';
  }

  const respuestas = {
    tramite: {
      texto: '📄 Para registrar un trámite:<br>1. Haz clic en <strong>Trámite</strong> en la página de inicio.<br>2. Llena el formulario con tus datos y descripción.<br>3. Envía y guarda tu <strong>código de seguimiento</strong>.',
      waMensaje: 'Hola, quiero registrar un trámite en la municipalidad'
    },
    codigo: {
      texto: '🔍 Tu código de seguimiento es del formato <strong>SAC-YYYYMMDD-XXXX</strong>.<br>Lo recibiste al registrar tu solicitud.<br>Ingrésalo en el recuadro de <em>"Consultar estado"</em> en esta página.',
      waMensaje: 'Hola, perdí mi código de seguimiento y necesito ayuda'
    },
    estado: {
      texto: '📋 Los tiempos dependen del tipo de solicitud:<br>• <strong>Consulta:</strong> 1–2 días hábiles<br>• <strong>Trámite:</strong> 3–5 días hábiles<br>• <strong>Reclamo:</strong> hasta 15 días hábiles según ley.',
      waMensaje: 'Hola, quiero saber el estado de mi solicitud'
    },
    pago: {
      texto: '💰 Puedes pagar tus tributos:<br>• Presencialmente en la caja municipal (Jr. Lima s/n).<br>• Usando esta plataforma: selecciona <strong>Pago</strong> en el inicio.<br>• Horario de caja: Lun–Vie 8am–5pm.',
      waMensaje: 'Hola, necesito información sobre el pago de mis tributos'
    },
    horario: {
      texto: '🕐 Horario de atención:<br>• <strong>Lun–Vie:</strong> 8:00am – 1:00pm y 2:00pm – 5:00pm<br>• <strong>Sábado:</strong> 8:00am – 12:00pm<br>• <strong>Domingo:</strong> Cerrado<br>📍 Jr. Lima s/n, San Agustín de Cajas',
      waMensaje: 'Hola, quiero saber el horario de atención'
    },
    reclamo: {
      texto: '⚠️ Para presentar un reclamo:<br>1. Selecciona <strong>Reclamo</strong> en la página de inicio.<br>2. Describe tu queja con el mayor detalle posible.<br>3. Tienes derecho a respuesta en <strong>máximo 15 días hábiles</strong>.',
      waMensaje: 'Hola, quiero presentar un reclamo a la municipalidad'
    },
    humano: {
      texto: '🧑 Perfecto, te conectamos con nuestro personal.<br>Haz clic en <strong>"Abrir WhatsApp"</strong> para chatear directamente con un asesor de atención ciudadana.',
      waMensaje: 'Hola, necesito hablar con un asesor de la municipalidad'
    }
  };

  function responder(key) {
    const r = respuestas[key];
    const body = document.getElementById('wa-body');
    // Ocultar preguntas
    document.getElementById('wa-preguntas').style.display = 'none';
    // Agregar respuesta
    const msg = document.createElement('div');
    msg.className = 'wa-msg-bot';
    msg.innerHTML = r.texto + '<div class="time">ahora</div>';
    body.appendChild(msg);
    // Agregar botón volver
    const backDiv = document.createElement('div');
    backDiv.className = 'wa-preguntas mt-2';
    backDiv.innerHTML = `
      <a href="https://wa.me/51933479498?text=\${encodeURIComponent(r.waMensaje)}"
         target="_blank" rel="noopener" class="wa-pregunta-btn text-center"
         style="background:#25d366;color:#fff;border-color:#25d366;text-decoration:none">
        <i class="bi bi-whatsapp me-1"></i> Continuar en WhatsApp
      </a>
      <button class="wa-pregunta-btn" onclick="reiniciarWA()">↩ Volver al menú</button>`;
    body.appendChild(backDiv);
    body.scrollTop = body.scrollHeight;
    // Actualizar link del footer
    document.getElementById('wa-footer-link').href =
      'https://wa.me/51933479498?text=' + encodeURIComponent(r.waMensaje);
  }

  function reiniciarWA() {
    const body = document.getElementById('wa-body');
    body.innerHTML = `
      <div class="wa-msg-bot">
        👋 ¡Hola! Soy el asistente del SAC.<br>¿En qué puedo ayudarte hoy?
        <div class="time">ahora</div>
      </div>
      <div class="wa-preguntas" id="wa-preguntas">
        <button class="wa-pregunta-btn" onclick="responder('tramite')">📄 ¿Cómo registro un trámite?</button>
        <button class="wa-pregunta-btn" onclick="responder('codigo')">🔍 ¿Dónde veo mi código de seguimiento?</button>
        <button class="wa-pregunta-btn" onclick="responder('estado')">📋 ¿Cuánto tarda mi solicitud?</button>
        <button class="wa-pregunta-btn" onclick="responder('pago')">💰 ¿Cómo pago mis tributos?</button>
        <button class="wa-pregunta-btn" onclick="responder('horario')">🕐 ¿Cuál es el horario de atención?</button>
        <button class="wa-pregunta-btn" onclick="responder('reclamo')">⚠️ Quiero presentar un reclamo</button>
        <button class="wa-pregunta-btn" onclick="responder('humano')">🧑 Hablar con una persona</button>
      </div>`;
    document.getElementById('wa-footer-link').href =
      'https://wa.me/51933479498?text=Hola,%20necesito%20ayuda%20con%20el%20SAC';
  }
</script>
</body>
</html>
