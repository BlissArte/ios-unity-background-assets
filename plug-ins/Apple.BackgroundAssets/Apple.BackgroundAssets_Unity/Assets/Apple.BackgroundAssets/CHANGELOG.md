# CHANGELOG
All notable changes to this project will be documented in this file.

## [1.0.0-blissarte.6] - 2026-12-08
- BlissArte patch: `EnsureLocalAvailabilityOfAssetPackAsync` (both overloads), `RemoveAssetPackAsync` and
  `ReconcilePreferredLanguagesAsync` complete when the operation succeeds. The wrapper called their completion handlers
  only on failure, so each task waited forever after a successful download or removal (apple/unityplugins#137, open).
  The multi-pack ensure had the same defect and is fixed the same way.
- BlissArte patch: `DownloadStatusUpdatesAsync` no longer stalls. The callback wrote the whole context back after the
  reader had replaced its semaphore, which could restore a stale one, so later updates woke nothing; updates now go
  through a queue whose semaphore never changes. Enumeration honours its cancellation token, and ending it unregisters
  the native handler (new `baw_assetpackmanager_downloadstatusupdates_end`) and frees the context, which leaked before.
- BlissArte patch: per-pack status handlers run when an all-packs handler is also registered; operator precedence had
  skipped them.

## [1.0.0-blissarte.5] - 2026-12-07
- BlissArte patch: Swift availability checking is back on. Every wrapper declaration that uses Background Assets is
  marked available from iOS, macOS, tvOS and visionOS 26.0, so the compiler rejects an unguarded call and each
  `#available` check runs at runtime. This replaces blissarte.4's `ProcessInfo` checks.
- BlissArte patch: `AssetPackManager.UnavailableReason` runs a preflight in the wrapper,
  `baw_assetpackmanager_unavailable_reason`, that never touches Background Assets: OS 26 or later, `BAAppGroupID` in
  Info.plist, the app group entitlement, and a downloader extension. While it reports a reason, every public
  `AssetPackManager` member throws `InvalidOperationException` instead of reaching Background Assets, which stops the app
  with a fatal error when the app isn't set up for it.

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
