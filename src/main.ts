import express from 'express';
import { setupCorsStrategy } from '#base/logic/cors/index.js';
import http from 'http';
import { setupDefaultRoute } from './router/routes/default.js';

const app = express();
const port = 7001;

const server = http.createServer(app);

//cors
setupCorsStrategy(app);

//router
setupDefaultRoute(app);

//run server
server.listen(port, () => {
  console.log(`Server is running at http://localhost:${port}`);
});
