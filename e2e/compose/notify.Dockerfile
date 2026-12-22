FROM golang:1.27.5@sha256:6d027efad34ec364b07fab03a7e27202f8be911509c6145fd7c35cdc5f251f3c AS build
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -o /tg-notify ./cmd/tg-notify

FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
COPY --from=build /tg-notify /tg-notify
COPY e2e/compose/notify-entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
