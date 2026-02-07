const http = require("http");

const server = http.createServer((req, res) => {
    res.statusCode = 200; // indica que a resposta foi bem sucedida
    res.setHeader("Content-Type", "Text/plain"); // define o formato da resposta
    res.end("hello, world!");
});

server.listen(3000, () => {console.log("servidor rodando na porta 3000");});