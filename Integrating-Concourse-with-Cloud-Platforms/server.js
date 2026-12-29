const http = require('http');
const port = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  res.setHeader('Content-Type', 'application/json');
  res.end(JSON.stringify({
    message: 'Hello from Concourse multi-cloud deployment',
    platform: process.env.CLOUD_PLATFORM || 'unknown',
    timestamp: new Date().toISOString()
  }));
});

server.listen(port, () => {
  console.log(`Server running on port ${port}`);
});
