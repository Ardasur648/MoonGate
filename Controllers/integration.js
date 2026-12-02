const http = require('http');

class MoonGateBridge {
    constructor(host = '127.0.0.1', port = 8080) {
        this.host = host;
        this.port = port;
    }

    sendEvent(data, callback) {
        const payload = JSON.stringify(data);
        const options = {
            hostname: this.host,
            port: this.port,
            path: '/bridge/js',
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Content-Length': payload.length
            }
        };

        const req = http.request(options, (res) => {
            let body = '';
            res.on('data', (chunk) => body += chunk);
            res.on('end', () => callback(null, body));
        });

        req.on('error', (e) => callback(e));
        req.write(payload);
        req.end();
    }
}

module.exports = MoonGateBridge;