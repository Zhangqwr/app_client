.PHONY: api gen watch format icon build intl

# 更新openapi
api:
	flutter pub upgrade openapi

# 生成资源
assets:
	flutter packages pub run build_runner build

# 监听资源变化
watch:
	flutter packages pub run build_runner watch --delete-conflicting-outputs

# 生成资源
build:
	flutter packages pub run build_runner build --delete-conflicting-outputs

# 格式化代码
format:
	flutter format ./lib/

# 生成icon
icon:
	npx iconfont-flutter

# 同步多语言文件
intl:
	./scripts/translate_from_server.sh