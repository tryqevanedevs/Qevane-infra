FROM golang:1.22-bookworm AS build
WORKDIR /src
COPY .sources/Qevane-archive/ ./
RUN CGO_ENABLED=0 go build -trimpath -o /archive-service .
FROM debian:bookworm-slim
RUN mkdir -p /data && chown 65532:65532 /data
COPY --from=build /archive-service /usr/local/bin/archive-service
USER 65532:65532
CMD ["archive-service","-dir","/data","-listen","0.0.0.0:8080"]
