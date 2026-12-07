# BlissArte fork

This fork of [apple/unityplugins](https://github.com/apple/unityplugins) carries patches for BlissArte's games. Each patch bumps the plug-in's version to `<upstream>-blissarte.N`, adds a CHANGELOG entry that starts "BlissArte patch:", and is vendored as the built tarball into the game repo's `Packages/Vendor/Apple`.

Check upstream for a fix (releases, merged pull requests, issues) before writing a patch.

## OS versions

The games support iOS versions older than some of these frameworks (Background Assets needs iOS 26, and parts of it need iOS 27). Code that calls a newer API checks the running OS version at runtime, and the compiler must enforce it:

- Keep Swift availability checking on. `-disable-availability-checking` also compiles every `#available` condition to `true`; `1.0.0-blissarte.3` shipped that way and crashed on iOS 26.5 calling an iOS 27 API.
- Mark declarations that use a newer framework `@available(...)`, reach them only inside `#available` checks, and weak-link the framework in the wrapper's own target.
- After building, check the wrapper with `xcrun vtool -show-build` (minimum OS), `xcrun otool -L` (newer frameworks `weak`) and `xcrun otool -tV | grep -c __isPlatformVersionAtLeast` (the checks survived), then launch the app on the oldest, a middle and the newest simulator runtime.

The game repo's `Docs/agents/ios-native.md` has the full rules.
