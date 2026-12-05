document.addEventListener('DOMContentLoaded', () => {
  const serverDot = document.getElementById('server-dot');
  const envBadge = document.getElementById('env-badge');
  const healthStatus = document.getElementById('health-status');
  const healthTimestamp = document.getElementById('health-timestamp');
  const btnRefreshHealth = document.getElementById('btn-refresh-health');

  const reqMethod = document.getElementById('req-method');
  const reqUrl = document.getElementById('req-url');
  const reqBody = document.getElementById('req-body');
  const bodyEditorWrapper = document.getElementById('body-editor-wrapper');
  const btnSendRequest = document.getElementById('btn-send-request');
  const resStatus = document.getElementById('res-status');
  const resOutput = document.getElementById('res-output');

  // 1. Check /health endpoint on load
  async function checkHealth() {
    try {
      const response = await fetch('/health');
      const data = await response.json();

      if (response.ok && data.status === 'UP') {
        serverDot.className = 'badge-dot online';
        healthStatus.textContent = 'ONLINE (UP)';
        envBadge.textContent = data.environment || 'development';
        healthTimestamp.textContent = `Last checked: ${new Date(data.timestamp).toLocaleTimeString()}`;
      } else {
        throw new Error('Service degraded');
      }
    } catch (err) {
      serverDot.className = 'badge-dot offline';
      healthStatus.textContent = 'OFFLINE';
      envBadge.textContent = 'error';
      healthTimestamp.textContent = 'Unable to reach /health';
    }
  }

  // 2. Toggle JSON body editor for POST / PATCH
  reqMethod.addEventListener('change', () => {
    const needsBody = ['POST', 'PATCH', 'PUT'].includes(reqMethod.value);
    bodyEditorWrapper.classList.toggle('hidden', !needsBody);
  });

  // 3. Preset endpoint buttons
  document.querySelectorAll('.chip').forEach((chip) => {
    chip.addEventListener('click', () => {
      reqMethod.value = chip.dataset.method;
      reqUrl.value = chip.dataset.url;
      reqMethod.dispatchEvent(new Event('change'));
    });
  });

  // 4. Send test HTTP request
  async function sendTestRequest() {
    const method = reqMethod.value;
    const url = reqUrl.value.trim();

    if (!url) return;

    resStatus.textContent = 'Loading...';
    resStatus.className = 'status-tag';

    const options = {
      method,
      headers: { 'Content-Type': 'application/json' },
    };

    if (['POST', 'PATCH', 'PUT'].includes(method) && reqBody.value.trim()) {
      try {
        JSON.parse(reqBody.value); // Validate JSON syntax before sending
        options.body = reqBody.value;
      } catch (e) {
        resStatus.textContent = 'Invalid JSON';
        resStatus.className = 'status-tag err';
        resOutput.textContent = `JSON Parse Error: ${e.message}`;
        return;
      }
    }

    try {
      const start = performance.now();
      const response = await fetch(url, options);
      const duration = Math.round(performance.now() - start);
      const data = await response.json();

      resStatus.textContent = `${response.status} ${response.statusText} (${duration}ms)`;
      resStatus.className = response.ok ? 'status-tag ok' : 'status-tag err';
      resOutput.textContent = JSON.stringify(data, null, 2);
    } catch (error) {
      resStatus.textContent = 'Network Error';
      resStatus.className = 'status-tag err';
      resOutput.textContent = error.message;
    }
  }

  btnRefreshHealth.addEventListener('click', checkHealth);
  btnSendRequest.addEventListener('click', sendTestRequest);

  // Initial status check
  checkHealth();
});