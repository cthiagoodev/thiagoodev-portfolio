ARG FLUTTER_IMAGE=portfolio-flutter:3.50.3
FROM ${FLUTTER_IMAGE} AS build

ARG API_URL

WORKDIR /app

COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get

COPY . .
RUN flutter build web --release --dart-define=API_URL=${API_URL}

FROM nginxinc/nginx-unprivileged:1.27-alpine AS runtime

ARG WEB_PORT

COPY --chown=nginx:nginx nginx.conf /etc/nginx/templates/default.conf.template
COPY --from=build --chown=nginx:nginx /app/build/web /usr/share/nginx/html

EXPOSE ${WEB_PORT}

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1:${WEB_PORT}/ || exit 1
