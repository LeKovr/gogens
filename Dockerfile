
# Docker image versions
ARG go_ver=v1.23.6-alpine3.21.3

# Docker images
ARG go_img=ghcr.io/dopos/golang-alpine

ARG gen_ver=v1.36.4
ARG gen_nats_ver=v0.18.1
ARG gen_doc_ver=v1.5.1
ARG gen_mock_ver=v0.5.0
ARG gen_http_ver=v1.6.0
ARG gen_validate_ver=v1.2.1
ARG gen_openapi_ver=v0.7.0
ARG gowrap_ver=v1.3.10
ARG esbuild_ver=v0.15.9

FROM ${go_img}:${go_ver} AS golang

ENV CGO_ENABLED=0 GO111MODULE=on

ARG gen_ver
ARG gen_nats_ver
ARG gen_doc_ver
ARG gen_mock_ver
ARG gen_http_ver
ARG gen_validate_ver
ARG gen_openapi_ver
ARG gowrap_ver
ARG esbuild_ver

RUN apk add --no-cache bash curl git jq make openssl protoc && \
    addgroup -S nonroot && \
    adduser -S nonroot -G nonroot

USER nonroot

RUN go install google.golang.org/protobuf/cmd/protoc-gen-go@${gen_ver} ; \
	go install github.com/LeKovr/natsrpc/cmd/protoc-gen-natsrpc@${gen_nats_ver} ; \
	go install github.com/pseudomuto/protoc-gen-doc/cmd/protoc-gen-doc@${gen_doc_ver} ; \
	go install go.uber.org/mock/mockgen@${gen_mock_ver} ; \
	go install github.com/nametake/protoc-gen-gohttp@${gen_http_ver} ; \
	go install github.com/envoyproxy/protoc-gen-validate@${gen_validate_ver} ; \
	go install github.com/google/gnostic/cmd/protoc-gen-openapi@${gen_openapi_ver} ; \
	go install github.com/hexdigest/gowrap/cmd/gowrap@${gowrap_ver} ; \
	go install github.com/evanw/esbuild/cmd/esbuild@${esbuild_ver}

FROM ghcr.io/dopos/docker-alpine:v3.21.3

RUN apk add --no-cache bash curl make protoc

COPY --from=golang /go/bin /go/bin

COPY template.tmpl .
COPY proto.config.swagger.yaml .

COPY include /usr/include

ENV PATH="/go/bin:${PATH}"
