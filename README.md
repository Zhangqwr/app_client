# 编译预处理
flutter packages pub run build_runner build

# 自我升级
flutter upgrade

# 运行web版本
flutter run web   


# 创建web
 flutter create .

# 创建依赖项目
openapi-generator-cli generate -g dart-dio-next -i http://localhost:5555/openapi.json -o openapi
