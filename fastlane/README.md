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

### ios submit_for_review

```sh
[bundle exec] fastlane ios submit_for_review
```

Push metadata/review notes (no re-upload of binary/screenshots) and submit the attached build for App Review

### ios select_build

```sh
[bundle exec] fastlane ios select_build
```

Attach the latest processed build to the current App Store edit version (needed for the icon/build to show on the main App Store Connect page — TestFlight shows any processed build regardless, but the App Store version page only shows one that's explicitly attached). Polls until processing finishes, up to ~20 min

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

This README.md is auto-generated and will be re-generated every time [_fastlane_](https://fastlane.tools) is run.

More information about _fastlane_ can be found on [fastlane.tools](https://fastlane.tools).

The documentation of _fastlane_ can be found on [docs.fastlane.tools](https://docs.fastlane.tools).
