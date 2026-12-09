const http = require("http");
const fs = require("fs");

const PORT = process.env.PORT || 8000;

http.createServer((req, res) => {
    if (req.url === "/") {
        res.writeHead(200, {
            "Content-Type": "text/plain"
        });

        res.end("RvX Xray Server Online");
        return;
    }

    res.writeHead(404);
    res.end("Not Found");

}).listen(PORT, "0.0.0.0", () => {
    console.log("Server running on " + PORT);
});
