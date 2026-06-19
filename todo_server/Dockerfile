
# ── 빌드 스테이지 ──────────────────────────────
FROM dart:stable AS builder

WORKDIR /app

# 의존성 먼저 복사 (캐시 활용)
COPY pubspec.yaml pubspec.lock ./
RUN dart pub get

# 소스 복사
COPY . .

# dart_frog 빌드 (서버 번들링)
RUN dart pub global activate dart_frog_cli
RUN dart_frog build

# AOT 컴파일
RUN dart compile exe build/bin/server.dart -o build/server

# ── 실행 스테이지 ──────────────────────────────
FROM debian:bookworm-slim

WORKDIR /app

# 필요한 공유 라이브러리 복사 (AOT 바이너리 의존)
COPY --from=builder /runtime/ /
# 컴파일된 바이너리만 복사
COPY --from=builder /app/build/server /app/server

# 8080 포트 노출
EXPOSE 8080

# 서버 실행
CMD ["/app/server"]
