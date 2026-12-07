# gogens
Docker image with a set of golang generators for protobuf-based projects

## Why (in russian)

Описание сервиса в .proto позволяет генерить и документацию и множество полезного кода. Используемые для этого генераторы развиваются
и регулярно обновляют версии. Когда генераторы ставятся локально и в команде есть несколько разработчиков, может возникнуть
ситуация, что у разных разработчиков установлены разные версии генераторов. И они генерят разный код (например, зашивая в 
него свою версию). В результате коммиты замусориваются (а могут и портиться) не связанными с .proto изменениями 
сгенерированного кода. Посчитав это проблемой, мы нашли 2 решения:
1. Добавить версии генераторов в зависимости проекта
2. Собрать генераторы в образ docker и всей командой его использовать

Проект gogens - вариант решения 2.

## Generators

* [protobuf](https://google.golang.org/protobuf)
* [protoc-gen-go-grpc](https://google.golang.org/grpc/cmd/protoc-gen-go-grpc)
* [grpc-gateway](https://github.com/grpc-ecosystem/grpc-gateway/v2)
* [grpc-gateway-ts](https://github.com/grpc-ecosystem/protoc-gen-grpc-gateway-ts)
* [protoc-gen-openapiv2](https://github.com/grpc-ecosystem/grpc-gateway/v2)
* [natsrpc](https://github.com/LeKovr/natsrpc)
* [protoc-gen-doc](https://github.com/pseudomuto/protoc-gen-doc)
* [mockgen](https://go.uber.org/mock/mockgen)
* [protoc-gen-gohttp](https://github.com/nametake/protoc-gen-gohttp)
* [protoc-gen-validate](https://github.com/envoyproxy/protoc-gen-validate)
* [protoc-gen-openapi](https://github.com/google/gnostic)
* [gowrap](https://github.com/hexdigest/gowrap)
* [esbuild](https://github.com/evanw/esbuild)

## Imports

Все `.proto`-файлы (google/protobuf, google/api, natsrpc, openapiv3) поставляются через `protobuf.mod`
проекта. Папка `include` удалена из образа — она больше не нужна, `easyp` v1 разрешает импорты
из зависимостей манифеста, а `apk protobuf` даёт базовые `google/protobuf/*.proto`.

## Usage

```
cd api
make
```

Результат:

* `proto/README.md` - markdown docs for .proto
* `zgen/` - сгенерированный Go/TS-код
* `static/html/js/service.swagger.json` - OpenAPI spec

## Thanks

* https://github.com/higebu/docker-protoc-go
* https://github.com/TheThingsIndustries/docker-protobuf
