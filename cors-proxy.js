const express = require('express');
const request = require('request');
const app = express();

app.use('/', (req, res) => {
  const url = 'https://www.googleapis.com' + req.url;
  req.pipe(request(url)).pipe(res);
});

app.listen(8080, () => {
  console.log('CORS Proxy running on http://localhost:8080');
});
