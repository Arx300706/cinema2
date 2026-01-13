// Simple client-side logic for seat selection and navigation + backend save
(() => {
  const seatsContainer = document.getElementById('seats');
  const selectedCount = document.getElementById('selectedCount');
  const validateBtn = document.getElementById('validateBtn');

  // Helper to create seat grid (8 cols x 5 rows)
  function renderSeats() {
    if (!seatsContainer) return;
    const rows = 5, cols = 8;
    const frag = document.createDocumentFragment();
    for (let r = 0; r < rows; r++) {
      const row = document.createElement('div');
      row.className = 'd-flex gap-2 mb-2';
      for (let c = 0; c < cols; c++) {
        const id = (r+1) + '-' + (c+1);
        const btn = document.createElement('button');
        btn.type = 'button';
        btn.className = 'btn btn-outline-secondary btn-sm seat';
        btn.textContent = id;
        btn.dataset.seat = id;
        btn.addEventListener('click', () => toggleSeat(btn));
        row.appendChild(btn);
      }
      frag.appendChild(row);
    }
    seatsContainer.appendChild(frag);
  }

  function getSelected() {
    return Array.from(document.querySelectorAll('.seat.selected')).map(b => b.dataset.seat);
  }

  function toggleSeat(btn) {
    const selected = getSelected();
    if (!btn.classList.contains('selected') && selected.length >= 8) return alert('Maximum 8 places');
    btn.classList.toggle('selected');
    btn.classList.toggle('btn-outline-secondary');
    btn.classList.toggle('btn-success');
    selectedCount && (selectedCount.textContent = getSelected().length);
  }
 
  // Save selection and navigate to confirmation
  function validateSelection() {
    const film = document.getElementById('filmSelect')?.value || '';
    const session = document.getElementById('sessionSelect')?.value || '';
    const sessionId = document.getElementById('sessionId')?.value || '';
    const seats = getSelected();
    if (!seats.length) return alert('Veuillez sélectionner au moins une place.');
    const data = { film, session, sessionId, seats };
    sessionStorage.setItem('reservation', JSON.stringify(data));
    window.location.href = 'confirm.html';
  }

  // On confirmation page: populate recap and handle client form
  function setupConfirmPage() {
    const raw = sessionStorage.getItem('reservation');
    if (!raw) return;
    const res = JSON.parse(raw);
    document.getElementById('recapFilm') && (document.getElementById('recapFilm').textContent = res.film);
    document.getElementById('recapSession') && (document.getElementById('recapSession').textContent = res.session);
    document.getElementById('recapId') && (document.getElementById('recapId').textContent = res.sessionId);
    document.getElementById('recapSeats') && (document.getElementById('recapSeats').textContent = res.seats.join(', '));

    const form = document.getElementById('clientForm');
    if (form) {
      form.addEventListener('submit', (e) => {
        e.preventDefault();
        const name = document.getElementById('clientName').value.trim();
        const phone = document.getElementById('clientPhone').value.trim();
        const cin = document.getElementById('clientCIN').value.trim();
        if (!name || !phone || !cin) return alert('Remplissez tous les champs.');
        const booking = { client: { name, phone, cin }, reservation: res };

        // Envoyer au backend PHP
        fetch('api/save_booking.php', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify(booking)
        })
        .then(r => r.json())
        .then(resp => {
          if (resp && resp.success) {
            booking.serverId = resp.id;
            sessionStorage.setItem('booking', JSON.stringify(booking));
            window.location.href = 'success.html';
          } else {
            alert(resp.message || 'Erreur pendant l\'enregistrement');
          }
        })
        .catch(err => {
          console.error(err);
          alert('Erreur réseau lors de l\'enregistrement');
        });
      });
    }
  }

  // On success page: show booking details
  function setupSuccessPage() {
    const raw = sessionStorage.getItem('booking');
    if (!raw) return;
    const bk = JSON.parse(raw);
    document.getElementById('outBookingId') && (document.getElementById('outBookingId').textContent = bk.serverId || '');
    document.getElementById('outName') && (document.getElementById('outName').textContent = bk.client.name);
    document.getElementById('outPhone') && (document.getElementById('outPhone').textContent = bk.client.phone);
    document.getElementById('outCIN') && (document.getElementById('outCIN').textContent = bk.client.cin);
    document.getElementById('outFilmSession') && (document.getElementById('outFilmSession').textContent = bk.reservation.film + ' — ' + bk.reservation.session + ' (' + bk.reservation.sessionId + ')');
    document.getElementById('outSeats') && (document.getElementById('outSeats').textContent = bk.reservation.seats.join(', '));
  }

  // Initialize page-specific behavior
  document.addEventListener('DOMContentLoaded', () => {
    if (seatsContainer) {
      renderSeats();
      validateBtn && validateBtn.addEventListener('click', validateSelection);
    }
    setupConfirmPage();
    setupSuccessPage();
  });
})();
