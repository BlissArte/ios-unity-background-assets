# CHANGELOG
All notable changes to this project will be documented in this file.

## [1.0.0-blissarte.4] - 2026-12-07
- BlissArte patch: with Swift availability checking off, every `#available` check in the wrapper compiled to true, so
  iOS 26.0 to 26.x called iOS 27 APIs (`AssetPackManager.manifest`) and crashed. The wrapper now checks the running OS
  version with `ProcessInfo` instead.

## [1.0.0-blissarte.3] - 2026-12-07
- BlissArte patch: the iOS wrapper framework itself builds for iOS 15.0 and links BackgroundAssets.framework and
  libswiftSynchronization weakly (with Swift availability checking off), so it loads below iOS 26. The app-level weak
  linking alone left the embedded wrapper requiring both at launch.

## [1.0.0-blissarte.2] - 2026-12-07
- BlissArte patch: the build step compiles only for Apple build targets, like GameKit's, so a project whose active
  build target is Android compiles.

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
