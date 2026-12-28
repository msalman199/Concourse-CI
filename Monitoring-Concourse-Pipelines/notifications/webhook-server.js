const http = require('http');
const fs = require('fs');

const server = http.createServer((req, res) => {
    if (req.method === 'POST') {
        let body = '';
        req.on('data', chunk => { body += chunk.toString(); });
        req.on('end', () => {
            const timestamp = new Date().toISOString();
            const logEntry = timestamp + ' - Webhook received:\n' + body + '\n\n';
            fs.appendFileSync('webhook-notifications.log', logEntry);
            console.log(timestamp + ' - Notification received:');
            console.log(body);
            res.writeHead(200, {'Content-Type': 'application/json'});
            res.end(JSON.stringify({status: 'received', timestamp: timestamp}));
        });
    } else {
        res.writeHead(404, {'Content-Type': 'text/plain'});
        res.end('Not found');
    }
});

const PORT = 3000;
server.listen(PORT, () => {
    console.log('Webhook server listening on port ' + PORT);
});
