FROM dart:stable AS builder

WORKDIR /app

COPY pubspec.yaml pubspec.lock ./
RUN dart pub get

COPY . .
RUN dart_frog build
RUN dart compile exe .dart_frog/server.dart -o build/server

# 경량 런타임 이미지
FROM debian:bullseye-slim

# SQLite 라이브러리 설치
RUN apt-get update && apt-get install -y libsqlite3-0 && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY --from=builder /app/build/server ./server

# 데이터 볼륨
VOLUME ["/data"]
ENV DB_PATH=/data/todo.db

EXPOSE 8080
CMD ["./server"]
