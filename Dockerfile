FROM node:lts-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

WORKDIR /app
COPY package.json .
COPY package-lock.json .
COPY markdown-it-gds.js .

RUN npm ci --ignore-scripts
