<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Galeria y Video - Yakarta</title>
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
      <h1>Galeria visual y recorrido audiovisual</h1>
      <p>Espacios emblematicos, arquitectura y ambiente urbano de Yakarta.</p>
    </div>
  </header>

  <main class="container">
    <section class="gallery-flex">
      <figure class="gallery-card">
        <img src="img/rascacielo.jpg" alt="Horizonte de rascacielos y distrito financiero de Yakarta bajo cielo despejado" style="width:300px;height:300px;">  
        <figcaption>Distrito financiero y rascacielos modernos de Yakarta.</figcaption>
      </figure>
      <figure class="gallery-card">
        <img src="img/plaza.jpg" alt="Plaza Fatahillah en Kota Tua de Yakarta con edificios historicos y visitantes" style="width:300px;height:300px;"> 
        <figcaption>Plaza Fatahillah en Kota Tua, corazon historico de la ciudad.</figcaption>
      </figure>
      <figure class="gallery-card">
        <img src="img/mezquita.jpg" alt="Fachada principal de la Mezquita Istiqlal en Yakarta rodeada de jardines" style="width:300px;height:300px;"> 
        <figcaption>Mezquita Istiqlal en el centro de Yakarta.</figcaption>
      </figure>
    </section>

    <section class="video-section">
      <h2>Recorrido en video por Yakarta</h2>
      <p>Explora un recorrido audiovisual sobre la ciudad y su vida urbana en <a href="https://en.wikipedia.org/wiki/Jakarta" target="_blank" rel="noopener noreferrer">la entrada completa de Jakarta en Wikipedia</a>.</p>
      <div class="video-frame">
        <iframe src="https://www.youtube.com/embed/9YxzMi-o4Jc" title="Recorrido por Yakarta, capital de Indonesia" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
      </div>
    </section>
  </main>

  <footer class="site-footer">
    <p>&copy; 2026 William Mateo Garcia Mantilla</p>
  </footer>
</body>
</html>