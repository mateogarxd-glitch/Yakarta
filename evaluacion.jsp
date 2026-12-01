<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Autoevaluacion - Yakarta</title>
  <link rel="stylesheet" href="estilos.css">
</head>
<body>
  <header class="site-header">
  <nav class="navbar" aria-label="Navegacion principal">
    <a href="index.jsp" class="brand">Yakarta - Blog</a>
    <ul class="nav-links">
      <li><a href="index.jsp">Inicio</a></li>
      <li><a href="galeria.jsp">Galeria</a></li>
      <li><a href="evaluacion.jsp">Evaluacion</a></li>
    </ul>
  </nav>
    <div class="hero">
      <h1>Autoevaluacion interactiva sobre Yakarta</h1>
      <p>Responde las 5 preguntas y obten tu puntaje al instante en el navegador.</p>
    </div>
  </header>

  <main class="container">
    <section class="quiz-card">
      <h2>Cuestionario de repaso</h2>
      <form id="quiz-form" novalidate></form>
      <div id="quiz-resultado" class="resultado oculto" role="status" aria-live="polite"></div>
    </section>
  </main>

  <footer class="site-footer">
    <p>&copy; 2026 William Mateo Garcia Mantilla</p>
  </footer>

  <script src="app.js"></script>
</body>
</html>