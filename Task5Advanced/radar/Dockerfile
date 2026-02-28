FROM node:alpine AS base

WORKDIR /app

COPY ./package.json .

RUN npm install

RUN npm run build

RUN rm -rf radar/*
COPY ./data ./
COPY ./public ./public

CMD ["npm", "run", "serve"]
