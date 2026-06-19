APP_NAME := file_organizer
BUILD_DIR := build
ENTRY := bin/file_organizer.dart

.PHONY: build clean test coverage install

## 네이티브 실행 파일 빌드
build:
	@mkdir -p $(BUILD_DIR)
	dart compile exe $(ENTRY) -o $(BUILD_DIR)/$(APP_NAME)
	@echo "빌드 완료: $(BUILD_DIR)/$(APP_NAME)"

## 테스트 실행
test:
	dart test

## 커버리지 측정 및 리포트 생성
coverage:
	dart test --coverage=coverage
	dart pub global run coverage:format_coverage \
		--lcov \
		--in=coverage \
		--out=coverage/lcov.info \
		--packages=.dart_tool/package_config.json \
		--report-on=lib
	genhtml coverage/lcov.info -o coverage/html
	@echo "커버리지 리포트: coverage/html/index.html"

## 개발 모드 실행
run:
	dart run $(ENTRY) $(ARGS)

## /usr/local/bin에 설치
install: build
	cp $(BUILD_DIR)/$(APP_NAME) /usr/local/bin/$(APP_NAME)
	@echo "설치 완료: /usr/local/bin/$(APP_NAME)"

## 빌드 아티팩트 삭제
clean:
	rm -rf $(BUILD_DIR) coverage
