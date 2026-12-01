# SUDM iOS SDK

[简体中文](README.md)

Requires iOS 15.0 or later and Swift tools 5.6 or later.

## Integrate with Swift Package Manager

1. In Xcode, choose **File > Add Package Dependencies…** and enter `https://github.com/SUD-GLOBAL/sud-m-ios.git`.
2. Select **Exact Version**, enter `3.0.0`, and click **Add Package**.
3. Add the products you need to your app target. Add `-ObjC` to the target's **Other Linker Flags** and keep `$(inherited)`.

| Product | Use |
| --- | --- |
| `SUDM` | Base ad mediation SDK |
| `SUDM-sudad` | Base SDK and the SUDAD adapter |
| `SUDM-fake` | Base SDK and the test ad adapter |
| `SUDM-carty` | Base SDK and the Carty adapter |
| `SUDM-admob` | Base SDK and the AdMob adapter |
| `SUDM-max` | Base SDK and the MAX adapter |
| `SUDM-topon` | Base SDK, TopOn `6.5.90`, and its AdMob adapter |
| `SUDM-global` | Base SDK, Fake, Carty, AdMob, MAX, and TopOn |
| `SUDM-china` | Base SDK, Fake, Taku `6.5.90`, and SUDAD |

Use `import SUDM` in Swift and `#import <SUDM/SUDM.h>` in Objective-C.

SwiftPM adds `SUDCoreKit`, `SUDReport`, and the ad SDKs used by the selected product. Select one regional product per app target. Use `SUDM-china` for China and `SUDM-global` for other markets. Each product includes its regional `AnyThinkSDK`.

When using `SUDM-admob`, `SUDM-topon`, `SUDM-china`, or `SUDM-global`, set `GADApplicationIdentifier` and the required `SKAdNetworkItems` in your app's `Info.plist`. [AdMob setup guide](https://developers.google.com/admob/ios/quick-start#update_your_infoplist)
