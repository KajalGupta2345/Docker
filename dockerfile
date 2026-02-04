FROM node:18
# Linux OS + node.js

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY server.js ./

EXPOSE 3000

CMD [ "node","server.js" ]


