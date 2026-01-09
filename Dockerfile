FROM node:20-alpine AS builder
WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npm run build

FROM node:20-alpine
WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev

COPY --from=builder /app/build ./build
COPY --from=builder /app/index.html ./
COPY --from=builder /app/embed.html ./
COPY --from=builder /app/logo.svg ./
COPY --from=builder /app/styles-bundle.css ./
COPY --from=builder /app/styles-bundle.css.txt ./
COPY --from=builder /app/tutorial.png ./

USER node

EXPOSE 3333

CMD ["npm", "run", "server"]
