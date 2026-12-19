FROM golang:1.27.5@sha256:6d027efad34ec364b07fab03a7e27202f8be911509c6145fd7c35cdc5f251f3c AS build
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -o /fakeapi ./e2e/compose/fakeapi

FROM scratch
COPY --from=build /fakeapi /fakeapi
ENTRYPOINT ["/fakeapi"]
