# IDFA Viewer

A minimal single-purpose app that shows the device's advertising identifier (IDFA) and copies it to the clipboard. Built to register a test device in AdMob without installing third-party identifier apps.

- Requests App Tracking Transparency authorization, then displays the IDFA
- One copy button. No networking, no ads, no settings, no data collection
- Bundle ID: `net.oqzl.wh.idfa-viewer`, minimum iOS 17.2

## Build

```
xcodegen generate
open IDFAViewer.xcodeproj
```

Run on a physical device. If tracking is not authorized, the IDFA reads as all zeros.
