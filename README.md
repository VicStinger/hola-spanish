# vibecoded

I literally made this because Duolingo going full AI ANS ITS PRICE HIKES ANNOYED ME SO I HAD FREE CLAUDE MAKE THIS TO SHOW WE SHOULDNT BE CHARGES TO LEARN LANGUAGES.

# Hola

A small SwiftUI app for learning Spanish on iPhone and iPad.

## What's in it

- **Learn**: six lessons (greetings, introductions, numbers, food, travel, family) with flip cards and spoken pronunciation (Latin American or Spain accent).
- **Practice**: mixed multiple-choice quizzes, plus a review quiz built from the words you've marked as learned.
- **Progress**: XP, daily streak, words learned, best quiz score per lesson. Everything is stored on the device.

Requires iOS 16 or later. No third-party dependencies.

## Getting the IPA

The IPA is built by GitHub Actions on a macOS runner (`.github/workflows/build-ios.yml`).

1. Push to `main`, or open the **Actions** tab and run **Build iOS IPA** manually.
2. When the run finishes, open it and download the **Hola-unsigned-ipa** artifact.

The IPA is **unsigned**, so it won't install on a device as is. To put it on your iPhone, either:

- sideload it with a tool that signs it for you with your Apple ID (AltStore, Sideloadly), or
- add your own signing setup to the workflow (certificate and provisioning profile stored as repository secrets) and archive with `xcodebuild` using your team.

Change `PRODUCT_BUNDLE_IDENTIFIER` in `project.yml` to your own identifier before signing.

## Building locally (macOS)

```sh
brew install xcodegen
xcodegen generate
open Hola.xcodeproj
```

The `.xcodeproj` is generated from `project.yml` and is not committed.

## Adding lessons

Lessons live in `Hola/Models/CourseData.swift`. Add a `Lesson` with a unique `id` and cards with unique ids.
