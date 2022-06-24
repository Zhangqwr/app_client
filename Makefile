.PHONY: api gen watch format icon build intl symbol staging release firebase

# 更新openapi
api:
	flutter pub upgrade openapi

# 生成资源
gen:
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

# ios ppe环境打包
build_ios_ppe:
	flutter build ios --release --dart-define=DART_DEFINE_APP_ENV=preRelease

# android ppe环境打包
build_android_ppe:
	flutter build appbundle --dart-define=DART_DEFINE_APP_ENV=preRelease


# 发布测试包
develop:
	./scripts/release-ios.sh debug
	./scripts/upload-pgyer.sh /Users/stormyang/Code/topgamers/cs2go-app/build/app/outputs/ipa/app_client.ipa
	./scripts/release-android.sh debug
	./scripts/upload-pgyer.sh /Users/stormyang/Code/topgamers/cs2go-app/build/app/outputs/flutter-apk/app-develop-debug.apk

# 发布测试包
staging:
	./scripts/release-ios.sh preRelease
	./scripts/upload-pgyer.sh /Users/stormyang/Code/topgamers/cs2go-app/build/app/outputs/ipa/app_client.ipa
	./scripts/release-android.sh preRelease
	./scripts/upload-pgyer.sh /Users/stormyang/Code/topgamers/cs2go-app/build/app/outputs/flutter-apk/app-staging-debug.apk

# 发布测试包
release:
	./scripts/release-ios.sh release
	./scripts/upload-pgyer.sh /Users/stormyang/Code/topgamers/cs2go-app/build/app/outputs/ipa/app_client.ipa
	./scripts/release-android.sh release
	./scripts/upload-pgyer.sh /Users/stormyang/Code/topgamers/cs2go-app/build/app/outputs/flutter-apk/app-production-release.apk

firebase:
	flutterfire configure -i "com.cs2go.thai"
