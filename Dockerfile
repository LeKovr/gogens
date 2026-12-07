
# Docker image versions
ARG go_ver=v1.26.11-alpine3.24.4
# Docker images
ARG go_img=ghcr.io/dopos/golang-alpine

FROM ${go_img}:${go_ver} AS golang

ARG TARGETARCH

RUN apk update && \
    apk add --no-cache bash curl git jq make openssl protoc zip && \
    rm -rf /var/cache/apk/* && \
    addgroup -S nonroot && \
    adduser -S nonroot -G nonroot

ENV CGO_ENABLED=0 GO111MODULE=on

RUN go install google.golang.org/protobuf/cmd/protoc-gen-go@v1.36.12 && \
    go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@v1.5.1 && \
    go install github.com/hexdigest/gowrap/cmd/gowrap@v1.5.0 && \
    go install github.com/LeKovr/natsrpc/cmd/protoc-gen-natsrpc@v0.18.2 && \
    go install github.com/pseudomuto/protoc-gen-doc/cmd/protoc-gen-doc@v1.5.1 && \
    go install go.uber.org/mock/mockgen@v0.6.0 && \
    go install github.com/nametake/protoc-gen-gohttp@v1.6.0 && \
    go install github.com/google/gnostic/cmd/protoc-gen-openapi@v0.7.0 && \
    go install github.com/princjef/gomarkdoc/cmd/gomarkdoc@v1.1.0 && \
    go install github.com/evanw/esbuild/cmd/esbuild@v0.28.2 && \
    go install github.com/easyp-tech/easyp/cmd/easyp@v1.0.0

# grpc-gateway plugins can't be installed together with plugins from other modules
RUN go install github.com/grpc-ecosystem/grpc-gateway/v2/protoc-gen-grpc-gateway@v2.27.3 && \
    go install github.com/grpc-ecosystem/grpc-gateway/v2/protoc-gen-openapiv2@v2.27.3 && \
    go install github.com/grpc-ecosystem/protoc-gen-grpc-gateway-ts@v1.1.2

LABEL org.opencontainers.image.url="https://gitflic.ru/project/dcape/gogens" \
      org.opencontainers.image.title="gogens" \
      org.opencontainers.image.description="golang + генераторы кода"

USER nonroot

FROM ghcr.io/dopos/docker-alpine:v3.24.4

# git is required by easyp for fetching protobuf deps (easyp mod download)
RUN apk add --no-cache bash curl git make protoc

COPY --from=golang /go/bin /go/bin

COPY template.tmpl .

ENV PATH="/go/bin:${PATH}"
