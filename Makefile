.PHONY: api gen

api:
	flutter pub upgrade openapi

assets:
	flutter packages pub run build_runner build
