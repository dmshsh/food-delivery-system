// Starts the API and the website in one container (used by the root Dockerfile).
// The API listens on port 3001 inside the container; the website listens on $PORT, which the host
// assigns. If either process stops, the other is stopped too and the container
// exits, so the host restarts it instead of serving half an application.
import { spawn } from 'node:child_process';

const port = process.env.PORT ?? '3000';

const children = [
  spawn('node', ['dist/main.js'], {
    cwd: 'src/api',
    stdio: 'inherit',
    env: { ...process.env, PORT: '3001' },
  }),
  spawn('node', ['../../node_modules/next/dist/bin/next', 'start', '-p', port, '-H', '0.0.0.0'], {
    cwd: 'src/web',
    stdio: 'inherit',
    env: { ...process.env, API_URL: 'http://127.0.0.1:3001' },
  }),
];

let stopping = false;
function stopAll(code) {
  if (stopping) return;
  stopping = true;
  for (const child of children) if (child.exitCode === null) child.kill('SIGTERM');
  setTimeout(() => process.exit(code), 5000).unref();
}

for (const child of children) {
  child.on('exit', (code) => stopAll(code ?? 1));
}
process.on('SIGTERM', () => stopAll(0));
process.on('SIGINT', () => stopAll(0));
