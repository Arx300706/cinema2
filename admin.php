<?php
// Simple admin page to list bookings in a table
 $file = __DIR__ . '/data/bookings.json';
 $bookings = [];
if (file_exists($file)) {
    $json = file_get_contents($file);
    $bookings = json_decode($json, true) ?: [];
}
?>
<!doctype html>
<html lang="fr">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin - Gestion Réservations</title>
    
    <!-- Google Fonts pour un style Cinéma -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Oswald:wght@400;500;700&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
    
    <!-- Bootstrap 5 (Utilisé pour la grille et la structure de base, mais surchargé par le CSS perso) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --bg-dark: #0a0a0c;
            --bg-panel: #15151a;
            --text-main: #e0e0e0;
            --text-muted: #a0a0a0;
            --accent-gold: #ffc107;
            --accent-red: #e50914;
            --border-color: #2c2c35;
            --row-hover: #1f1f26;
        }

        body {
            background-color: var(--bg-dark);
            background-image: radial-gradient(circle at 50% 0%, #1f1f2e 0%, var(--bg-dark) 70%);
            color: var(--text-main);
            font-family: 'Roboto', sans-serif;
            min-height: 100vh;
        }

        h1, h2, h3, h4, h5, .navbar-brand {
            font-family: 'Oswald', sans-serif;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* Container Principal */
        .container {
            max-width: 1200px;
        }

        /* Header */
        .page-header {
            border-bottom: 2px solid var(--border-color);
            padding-bottom: 1.5rem;
            margin-bottom: 2rem;
            position: relative;
        }

        .page-header h1 {
            color: #fff;
            text-shadow: 0 0 10px rgba(255, 193, 7, 0.3);
        }

        .btn-cinema {
            background: linear-gradient(45deg, #2a2a35, #3a3a45);
            border: 1px solid var(--border-color);
            color: #fff;
            font-family: 'Oswald', sans-serif;
            transition: all 0.3s ease;
        }

        .btn-cinema:hover {
            border-color: var(--accent-gold);
            color: var(--accent-gold);
            box-shadow: 0 0 15px rgba(255, 193, 7, 0.2);
        }

        /* Filtres */
        .filter-panel {
            background-color: var(--bg-panel);
            padding: 1.5rem;
            border-radius: 8px;
            border: 1px solid var(--border-color);
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }

        .form-label {
            color: var(--accent-gold);
            font-weight: 500;
            font-size: 0.9rem;
            text-transform: uppercase;
        }

        .form-select {
            background-color: var(--bg-dark);
            border: 1px solid var(--border-color);
            color: var(--text-main);
        }

        .form-select:focus {
            background-color: var(--bg-dark);
            border-color: var(--accent-gold);
            color: #fff;
            box-shadow: 0 0 0 0.25rem rgba(255, 193, 7, 0.15);
        }

        /* Tableau Style Cinéma */
        .table-responsive {
            background-color: var(--bg-panel);
            border-radius: 8px;
            padding: 1rem;
            box-shadow: 0 20px 50px rgba(0,0,0,0.5);
            border: 1px solid var(--border-color);
        }

        .table {
            color: var(--text-main);
            margin-bottom: 0;
            border-collapse: separate;
            border-spacing: 0;
        }

        .table thead th {
            background-color: transparent;
            border-bottom: 2px solid var(--accent-gold);
            color: var(--accent-gold);
            font-family: 'Oswald', sans-serif;
            font-weight: 500;
            text-transform: uppercase;
            font-size: 0.95rem;
            padding: 1rem;
        }

        .table tbody tr {
            transition: all 0.2s ease;
            background-color: transparent;
        }

        .table tbody td {
            border-bottom: 1px solid var(--border-color);
            padding: 1rem;
            vertical-align: middle;
        }

        /* Effet de survol des lignes */
        .table tbody tr:hover {
            background-color: var(--row-hover);
            transform: scale(1.005);
            box-shadow: 0 4px 15px rgba(0,0,0,0.3);
            z-index: 1;
            position: relative;
        }

        /* Dernière ligne sans bordure inférieure */
        .table tbody tr:last-child td {
            border-bottom: none;
        }

        /* Badges et spécificités de cellules */
        .badge-status {
            background-color: rgba(40, 167, 69, 0.2);
            color: #28a745;
            border: 1px solid #28a745;
            padding: 0.35em 0.65em;
            font-weight: 500;
            border-radius: 4px;
            font-family: 'Oswald', sans-serif;
            letter-spacing: 0.5px;
        }

        .cell-film {
            font-weight: 500;
            color: #fff;
        }

        .cell-seats {
            font-family: monospace;
            background: rgba(255,255,255,0.05);
            padding: 2px 6px;
            border-radius: 4px;
            color: var(--accent-gold);
        }

        .cell-client {
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        .cell-id {
            font-family: monospace;
            color: var(--text-muted);
            font-size: 0.85rem;
        }

        .cell-date {
            font-size: 0.85rem;
            color: #6c757d;
        }

        /* Scrollbar personnalisée */
        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }
        ::-webkit-scrollbar-track {
            background: var(--bg-dark); 
        }
        ::-webkit-scrollbar-thumb {
            background: #333; 
            border-radius: 4px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: var(--accent-gold); 
        }
    </style>
  </head>
  <body>
    <div class="container py-5">
      
      <!-- Header -->
      <div class="page-header d-flex flex-column flex-md-row justify-content-between align-items-md-center">
        <div>
            <h1 class="mb-2">Administration</h1>
            <p class="text-muted mb-0">Gestion des réservations de séances</p>
        </div>
        <div class="mt-3 mt-md-0">
          <a href="index.html" class="btn btn-cinema px-4 py-2">
             &larr; Retour au site
          </a>
        </div>
      </div>

      <!-- Filter Panel -->
      <div class="filter-panel shadow-sm">
        <div class="row align-items-end">
            <div class="col-md-4">
                <label for="filterSession" class="form-label mb-2">Filtrer par séance</label>
                <select id="filterSession" class="form-select form-select-lg">
                    <option value="">Toutes les séances</option>
                </select>
            </div>
            <div class="col-md-8 text-md-end mt-3 mt-md-0">
                <span class="text-muted" style="font-size: 0.9rem;">
                    <?php echo count($bookings); ?> Réservation(s) trouvée(s)
                </span>
            </div>
        </div>
      </div>

      <!-- Table Area -->
      <div class="table-responsive">
        <table class="table table-hover" id="bookingsTable">
          <thead>
            <tr>
              <th class="ps-3">Séance</th>
              <th>Film</th>
              <th>Places</th>
              <th>État</th>
              <th>Client</th>
              <th class="text-end">Réf #ID</th>
              <th class="text-end pe-3">Date</th>
            </tr>
          </thead>
          <tbody>
<?php if (empty($bookings)): ?>
            <tr>
                <td colspan="7" class="text-center py-5 text-muted">
                    Aucune réservation trouvée pour le moment.
                </td>
            </tr>
<?php else: ?>
    <?php foreach ($bookings as $b):
        $sess = $b['reservation']['session'] ?? '';
        $film = $b['reservation']['film'] ?? '';
        $seats = isset($b['reservation']['seats']) ? implode(', ', $b['reservation']['seats']) : '';
        $clientName = $b['client']['name'] ?? '';
        $clientPhone = $b['client']['phone'] ?? '';
        // Affichage "Nom / Tél" plus propre
        $clientDisplay = $clientName . ($clientPhone ? '<br><small class="text-muted" style="font-size:0.8em">'.$clientPhone.'</small>' : '');
        
        $state = 'Confirmé'; // Vous pouvez rendre cela dynamique si vous avez d'autres états
        $id = $b['id'] ?? '';
        $created = $b['created'] ?? '';
    ?>
            <tr data-session="<?= htmlspecialchars($sess) ?>">
              <td class="ps-3">
                  <span class="fw-bold text-white"><?= htmlspecialchars($sess) ?></span>
              </td>
              <td class="cell-film"><?= htmlspecialchars($film) ?></td>
              <td class="cell-seats"><?= htmlspecialchars($seats) ?></td>
              <td>
                  <span class="badge-status"><?= htmlspecialchars($state) ?></span>
              </td>
              <td class="cell-client"><?= $clientDisplay ?></td>
              <td class="text-end cell-id">#<?= htmlspecialchars($id) ?></td>
              <td class="text-end pe-3 cell-date"><?= htmlspecialchars($created) ?></td>
            </tr>
    <?php endforeach; ?>
<?php endif; ?>
          </tbody>
        </table>
      </div>
    </div>

    <script>
      // Populate filter with unique sessions
      (function(){
        const rows = Array.from(document.querySelectorAll('#bookingsTable tbody tr'));
        const select = document.getElementById('filterSession');
        
        // Récupérer les sessions uniques
        const sessions = [...new Set(rows.map(r => r.dataset.session).filter(Boolean))].sort();
        
        sessions.forEach(s => {
          const opt = document.createElement('option'); 
          opt.value = s; 
          opt.textContent = s; 
          select.appendChild(opt);
        });
 
        // Logique de filtrage
        select.addEventListener('change', () => {
          const v = select.value;
          let visibleCount = 0;
          
          rows.forEach(r => {
            const match = (!v || r.dataset.session === v);
            r.style.display = match ? '' : 'none';
            if(match && !r.innerText.includes('Aucune réservation')) visibleCount++;
          });
        });
      })();
    </script>
  </body>
</html>