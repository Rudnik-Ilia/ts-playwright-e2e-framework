FROM mcr.microsoft.com/playwright:v1.65.0-noble

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

ENV CI=true

EXPOSE 8888

CMD ["bash", "./docker-entrypoint.sh"]
