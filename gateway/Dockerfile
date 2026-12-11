# Build context: vendor/openshorts/dashboard (see docker-compose.yml)
FROM node:18-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
# Empty = same-origin: the gateway proxies the API on the same domain.
ENV VITE_API_URL=""
RUN npm run build

FROM nginx:alpine
RUN apk add --no-cache apache2-utils
COPY --from=build /app/dist /usr/share/nginx/html
COPY --from=gateway nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=gateway entrypoint.sh /docker-entrypoint.d/40-basic-auth.sh
RUN chmod +x /docker-entrypoint.d/40-basic-auth.sh
EXPOSE 80
