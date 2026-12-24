FROM golang:1.27@sha256:3e9fdd830830e9c6005d172aefd8a14aa1fd193c9975c6cb244b7810173f6d1a AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -o /readest-hardcover-sync ./cmd/readest-hardcover-sync

FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
RUN adduser -D -s /bin/false app
USER app
WORKDIR /app
COPY --from=build /readest-hardcover-sync /usr/local/bin/
COPY static/ /app/static/
EXPOSE 8080
ENTRYPOINT ["readest-hardcover-sync"]
CMD ["serve"]
