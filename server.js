const express = require('express');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

const SUPABASE_URL = 'https://wnjopxusmwpqoxbukpkq.supabase.co';
const SUPABASE_PUBLISHABLE_KEY = 'sb_publishable_zlBnwVHqC_q1mcJCbwr64Q_Lyd55EXD';

// Serve Supabase JS client locally so the app works without external CDN dependency
app.get('/vendor/supabase.js', (req, res) => {
  res.sendFile(
    path.join(__dirname, 'node_modules', '@supabase', 'supabase-js', 'dist', 'umd', 'supabase.js')
  );
});

// Expose only public client configuration (publishable key only)
app.get('/config.js', (req, res) => {
  res.type('application/javascript');
  res.send(
    `window.APP_CONFIG = ${JSON.stringify({
      supabaseUrl: SUPABASE_URL,
      supabaseKey: SUPABASE_PUBLISHABLE_KEY,
    })};`
  );
});

// Serve static frontend files
app.use(express.static(path.join(__dirname, 'public')));

// Single-page application fallback
app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

app.listen(PORT, () => {
  console.log(`Product Catalogue server running at http://localhost:${PORT}`);
});
