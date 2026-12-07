# CHANGELOG
All notable changes to this project will be documented in this file.

## [1.0.0-blissarte.1] - 2026-12-06
- BlissArte patch: `BackgroundAssets.framework` and `libswiftSynchronization` are linked weakly, and the Downloader
  extension targets at least iOS 26.0, so an app with a lower minimum launches on older iOS. Call the plug-in only on
  iOS 26 or later.

## [1.0.0] - 2026-06-10
- Initial release. Exposes Apple's Background Assets framework to Unity developers, enabling
  out-of-band delivery of asset packs from the App Store or from a self-hosted server via
  `AssetPackManager`, `AssetPack`, and `AssetPackManifest`.
- The build step automatically configures the generated Xcode project with a Background Assets
  downloader extension and the accompanying hosting configuration.
