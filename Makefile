.PHONY: api gen watch format icon build intl symbol staging release clean release-web

clean:
	rm -rf ios/Pods/
	rm -rf ios/Podfile.lock
	flutter clean
	flutter pub get

# 更新openapi
api:
	flutter pub upgrade openapi

# 通过flutterGen更新本地资源引用
assets:
	fluttergen -c pubspec.yaml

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


# 发布 测试环境 测试包
develop:
	flutter clean
	./scripts/release-ios.sh debug
	./scripts/upload-pgyer.sh -k 7bd1e321cd608de4d0d0a6f69143a4c6 ./build/app/outputs/ipa/app_client.ipa
	./scripts/release-android.sh debug
	./scripts/upload-pgyer.sh -k 7bd1e321cd608de4d0d0a6f69143a4c6 ./build/app/outputs/flutter-apk/app-develop-release.apk

develop-ios:
	./scripts/release-ios.sh debug
	./scripts/upload-pgyer.sh -k 7bd1e321cd608de4d0d0a6f69143a4c6 ./build/app/outputs/ipa/app_client.ipa

develop-android:
	./scripts/release-android.sh debug
	./scripts/upload-pgyer.sh -k 7bd1e321cd608de4d0d0a6f69143a4c6 ./build/app/outputs/flutter-apk/app-develop-release.apk
# 发布 预上线环境 测试包
staging:
	flutter clean
	./scripts/release-ios.sh preRelease
	./scripts/release-android.sh preRelease

# 发布 正式环境 测试包
release:
	flutter clean
	./scripts/release-ios.sh release
	./scripts/upload-pgyer.sh -k 7bd1e321cd608de4d0d0a6f69143a4c6 ./build/app/outputs/ipa/app_client.ipa
	./scripts/release-android.sh release
	./scripts/upload-pgyer.sh -k ./build/app/outputs/flutter-apk/app-production-release.apk

release-web:
	./scripts/release-web.sh
