FROM golang:1.27.4@sha256:6c84d962396dfb090cedb41e7ec9e9f979888641bb159a317a2bcb11c4f99bd5 AS build
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -o /fakeapi ./e2e/compose/fakeapi

FROM scratch
COPY --from=build /fakeapi /fakeapi
ENTRYPOINT ["/fakeapi"]
