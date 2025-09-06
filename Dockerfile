# Stage 1: Build the app 
FROM golang:1.21 AS builder 
WORKDIR /app 
COPY . . 

RUN go build -o main . 

# Stage 2: Create minimal final image 
FROM gcr.io/distroless/static:latest 
COPY --from=builder /app/main / 
ENTRYPOINT ["/main"] 