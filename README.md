# SUDM iOS SDK

[English](README_en.md)

支持 iOS 15.0 及以上。包清单要求 Swift 工具版本 5.6 或更高。

## 通过 Swift Package Manager 集成

1. 在 Xcode 中选择 **File > Add Package Dependencies…**，输入 `https://github.com/SUD-GLOBAL/sud-m-ios.git`。
2. 选择 **Exact Version**，输入 `3.0.0`，点击 **Add Package**。
3. 将需要的产品添加到 App target，并在该 target 的 **Other Linker Flags** 中添加 `-ObjC`，保留 `$(inherited)`。

| 产品 | 用途 |
| --- | --- |
| `SUDM` | 广告聚合基础 SDK |
| `SUDM-sudad` | 基础 SDK 和 SUDAD 广告适配器 |
| `SUDM-fake` | 基础 SDK 和测试广告适配器 |
| `SUDM-carty` | 基础 SDK 和 Carty 适配器 |
| `SUDM-admob` | 基础 SDK 和 AdMob 适配器 |
| `SUDM-max` | 基础 SDK 和 MAX 适配器 |
| `SUDM-topon` | 基础 SDK、TopOn `6.5.90` 和配套的 AdMob 适配器 |
| `SUDM-global` | 基础 SDK、Fake、Carty、AdMob、MAX 和 TopOn |
| `SUDM-china` | 基础 SDK、Fake、Taku `6.5.90` 和 SUDAD |

Swift 中使用 `import SUDM`。Objective-C 中使用 `#import <SUDM/SUDM.h>`。

SwiftPM 会自动引入 `SUDCoreKit`、`SUDReport` 和所选产品用到的广告 SDK。在同一个 App target 中选择一套地区组合。国内使用 `SUDM-china`，海外使用 `SUDM-global`。两个组合各自提供对应地区的 `AnyThinkSDK`。

选择 `SUDM-admob`、`SUDM-topon`、`SUDM-china` 或 `SUDM-global` 时，在 App 的 `Info.plist` 中设置 `GADApplicationIdentifier` 和所需的 `SKAdNetworkItems`。[AdMob 接入文档](https://developers.google.com/admob/ios/quick-start#update_your_infoplist)
