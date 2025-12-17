FROM golang:1.24 AS build
WORKDIR /otus
COPY main.go .          
RUN go mod init sre-app
RUN go mod tidy || true
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /otus/sre-app ./main.go

FROM gcr.io/distroless/base-debian12
USER 10001:10001
COPY --from=build /otus/sre-app /sre-app
EXPOSE 8080
ENV PORT=8080
ENTRYPOINT ["/sre-app"]
