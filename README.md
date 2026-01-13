# Site de réservation simple

Fichiers créés:

- index.html — sélection du film, séance, ID et des places
- confirm.html — formulaire client (nom, téléphone, CIN) + récapitulatif
- success.html — page de confirmation
- api/save_booking.php — API PHP pour enregistrer les réservations
- data/bookings.json — stockage JSON des réservations
- assets/js/app.js — logique client (sélection, navigation)

Installation / exécution: 

1. Placez le dossier `cinema` dans votre répertoire web (ex: `/opt/lampp/htdocs/`).
2. Démarrez Apache / XAMPP:

```bash
sudo /opt/lampp/lampp start
```

3. Ouvrez dans le navigateur: http://localhost/cinema/index.html

Test:

1. Sélectionnez film, séance et places, puis validez.
2. Remplissez le formulaire (nom, téléphone, CIN) et validez.
3. La réservation sera envoyée à `api/save_booking.php` et stockée dans `data/bookings.json`.

Remarques:

- L'API est minimale et côté serveur avec stockage JSON. En production, remplacez par une base de données et ajoutez validation/auth.
