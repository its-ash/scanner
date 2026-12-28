STORE_ID := scanner

.PHONY: run build clean

run:
	flutter run

build:
	flutter build apk --release --target-platform android-arm64

clean:
	flutter clean
	rm -rf dist

# deploy, release, bump, store-check, store-meta, version
EXTRA_ASSETS := dist/scanbox.apk dist/folio.apk
RELEASE_DEPS := legacy-asset

legacy-asset:
	@mkdir -p dist && cp "$(APK)" dist/scanbox.apk && cp "$(APK)" dist/folio.apk

include store.mk
