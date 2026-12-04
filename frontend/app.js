async function api(url, method, body) {
  const res = await fetch(url, {
    method: method || 'GET',
    headers: { 'Content-Type': 'application/json' },
    body: body ? JSON.stringify(body) : undefined
  });
  const data = await res.json();
  if (!res.ok) {
    throw new Error(data.error || 'Something went wrong');
  }
  return data;
}

function showMessage(id, text, ok) {
  const box = document.getElementById(id);
  box.textContent = text;
  box.className = 'msg ' + (ok ? 'ok' : 'error');
}

function makeTable(rows) {
  if (!rows || rows.length === 0) {
    return '<p>No data found.</p>';
  }
  const cols = Object.keys(rows[0]);
  let html = '<table><tr>' + cols.map(c => '<th>' + c.replace(/_/g, ' ') + '</th>').join('') + '</tr>';
  rows.forEach(r => {
    html += '<tr>' + cols.map(c => '<td>' + (r[c] === null ? '' : r[c]) + '</td>').join('') + '</tr>';
  });
  return html + '</table>';
}

function fillSelect(id, rows, valueKey, labelFn) {
  const select = document.getElementById(id);
  select.innerHTML = rows.map(r => '<option value="' + r[valueKey] + '">' + labelFn(r) + '</option>').join('');
}

function drawNav() {
  const pages = [
    ['index.html', 'Home'],
    ['projects.html', 'Projects'],
    ['freelancers.html', 'Freelancers'],
    ['payments.html', 'Payments'],
    ['reviews.html', 'Reviews'],
    ['reports.html', 'Reports']
  ];
  const current = location.pathname.split('/').pop() || 'index.html';
  document.getElementById('nav').innerHTML = pages.map(p =>
    '<a href="' + p[0] + '"' + (p[0] === current ? ' class="active"' : '') + '>' + p[1] + '</a>'
  ).join('');
}

drawNav();
