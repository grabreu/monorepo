# mobile

Flutter app for Android and iOS, published to Google Play and the App Store.

**Status:** planned. No code yet.

## Planned stack

- Flutter (version pinned in `.fvmrc`)
- Consumes the existing API (`API_URL` set at build time with `--dart-define`)
- Distribution: Play Console internal track and TestFlight; production is promoted in the stores

## Planned layout

```text
apps/mobile/
├── .fvmrc
├── pubspec.yaml
├── analysis_options.yaml
├── lib/
├── test/
├── android/
└── ios/
```

No infrastructure in `infra/`: the stores are not managed by Terraform.

CI/CD: [`.github/workflows/mobile.yml`](../../.github/workflows/mobile.yml). See [ADR 0005](../../docs/adr/0005-flutter-mobile-app.md).
