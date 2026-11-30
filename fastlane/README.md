fastlane documentation
----

# Installation

Make sure you have the latest version of the Xcode command line tools installed:

```sh
xcode-select --install
```

For _fastlane_ installation instructions, see [Installing _fastlane_](https://docs.fastlane.tools/#installing-fastlane)

# Available Actions

## iOS

### ios provision

```sh
[bundle exec] fastlane ios provision
```

Fetch/create the App Store distribution signing cert + provisioning profile

### ios build

```sh
[bundle exec] fastlane ios build
```

Build the app (no signing/upload) — sanity check before anything else

### ios register_bundle_id

```sh
[bundle exec] fastlane ios register_bundle_id
```

Register the com.quc.app Bundle ID (one-time) — the App Store Connect *app* record itself can't be created this way, see below

### ios register_app

```sh
[bundle exec] fastlane ios register_app
```

Manual step — Apple's public API can't create the app record itself (verified: 'apps' only allows GET/UPDATE, not CREATE)

### ios upload_metadata

```sh
[bundle exec] fastlane ios upload_metadata
```

Upload App Store metadata + screenshots only (no binary) — safe to re-run any time

### ios release

```sh
[bundle exec] fastlane ios release
```

Build, sign, and upload a new release to App Store Connect (TestFlight + App Store metadata/screenshots)

----


## Android

### android deploy

```sh
[bundle exec] fastlane android deploy
```

Build and upload a new release to Google Play

----


## ios_test

### ios_test build_only

```sh
[bundle exec] fastlane ios_test build_only
```



----

This README.md is auto-generated and will be re-generated every time [_fastlane_](https://fastlane.tools) is run.

More information about _fastlane_ can be found on [fastlane.tools](https://fastlane.tools).

The documentation of _fastlane_ can be found on [docs.fastlane.tools](https://docs.fastlane.tools).
