# SUDM iOS SDK

[English](README_en.md)

支持 iOS 15.0 及以上。包清单要求 Swift 工具版本 5.9 或更高。

## 通过 Swift Package Manager 集成

1. 在 Xcode 中选择 **File > Add Package Dependencies…**，输入 `https://github.com/SUD-GLOBAL/sud-m-ios.git`。
2. 选择 **Exact Version**，输入 `3.3.0`，点击 **Add Package**。
3. 将需要的产品添加到 App target，并在该 target 的 **Other Linker Flags** 中添加 `-ObjC`，保留 `$(inherited)`。

| 产品 | 用途 |
| --- | --- |
| `SUDM` | 广告聚合基础 SDK |
| `SUDM-sudad` | 基础 SDK 和 SUDAD 广告适配器 |
| `SUDM-carty` | 基础 SDK 和 Carty 适配器 |
| `SUDM-admob` | 基础 SDK 和 AdMob 适配器 |
| `SUDM-max` | 基础 SDK 和 MAX 适配器 |
| `SUDM-topon` | 基础 SDK、TopOn `6.5.90` 和配套的 AdMob 适配器 |
| `SUDM-gdt` | 基础 SDK 和优量汇（GDT）适配器 |
| `SUDM-gromore` | 基础 SDK 和 GroMore（穿山甲）适配器 |
| `SUDM-global` | 基础 SDK、Carty、AdMob、MAX 和 TopOn |
| `SUDM-china` | 基础 SDK、Taku `6.5.90` 和 SUDAD |

Swift 中使用 `import SUDM`。Objective-C 中使用 `#import <SUDM/SUDM.h>`。

SwiftPM 会自动引入 `SUDCoreKit`、`SUDReport` 和所选产品用到的广告 SDK。在同一个 App target 中选择一套地区组合。国内使用 `SUDM-china`，海外使用 `SUDM-global`。两个组合各自提供对应地区的 `AnyThinkSDK`。

选择 `SUDM-admob`、`SUDM-topon`、`SUDM-china` 或 `SUDM-global` 时，在 App 的 `Info.plist` 中设置 `GADApplicationIdentifier` 和所需的 `SKAdNetworkItems`。[AdMob 接入文档](https://developers.google.com/admob/ios/quick-start#update_your_infoplist)

## 通过 CocoaPods 集成

在 `Podfile` 中配置 SUD 源和 CocoaPods CDN，按需选择国内或海外组合：

```ruby
source 'https://github.com/SUD-GLOBAL/Specs.git'
source 'https://cdn.cocoapods.org/'

pod 'SUDM/china', '3.3.0'
# 海外组合：将上一行替换为 pod 'SUDM/global', '3.3.0'
```

随后运行 `pod install --repo-update`。CocoaPods 的 `SUDM` 默认选择 `global`；仅需基础运行时时使用 `SUDM/base`。基础库依赖会自动解析。
