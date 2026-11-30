FROM node:22.19.0-alpine3.22@sha256:d2166de198f26e17e5a442f537754dd616ab069c47cc57b889310a717e0abbf9 AS build
WORKDIR /app
RUN npm install --global npm@11.12.1
COPY package*.json ./
RUN npm ci
ARG PUBLIC_SITE_URL=https://nodens.dev
ARG PUBLIC_CONTACT_EMAIL=dustin@nodens.dev
ARG PUBLIC_GITHUB_URL=https://github.com/pxm-0
ARG PUBLIC_BOOKING_URL=
ENV PUBLIC_SITE_URL=$PUBLIC_SITE_URL \
    PUBLIC_CONTACT_EMAIL=$PUBLIC_CONTACT_EMAIL \
    PUBLIC_GITHUB_URL=$PUBLIC_GITHUB_URL \
    PUBLIC_BOOKING_URL=$PUBLIC_BOOKING_URL
COPY . .
RUN npm run build

FROM nginx:1.31.10-alpine3.24@sha256:7fc0fb4af7bf006aeb31aea88069976060f8f0a0a86b667126742cc17f4e31ae
RUN apk upgrade --no-cache
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1/healthz || exit 1
