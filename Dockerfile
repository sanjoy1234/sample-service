FROM golang:1.23-alpine AS builder
WORKDIR /src
COPY src/go.mod src/go.sum* ./
RUN go mod download
COPY src/ .
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags='-s -w' -o /out/app .

FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=builder /out/app /app
ENV PORT=8080
EXPOSE 8080
USER nonroot:nonroot
ENTRYPOINT ["/app"]
