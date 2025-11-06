# syntax=docker/dockerfile:1

FROM quay.io/projectquay/golang:1.25 AS builder

ARG TARGETOS
ARG TARGETARCH

WORKDIR /go/src/app
COPY . .
RUN make ${TARGETOS}-${TARGETARCH}

FROM alpine:latest AS runner
WORKDIR /
COPY --from=builder /go/src/app/app .
RUN apk add -u file

ENTRYPOINT ["file", "/app"]
