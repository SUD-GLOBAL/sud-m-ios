// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SUDM",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "SUDM", targets: ["SUDMIntegration"]),
        .library(name: "SUDM-sudad", targets: ["SUDMIntegration", "SUDAD", "SUDMAdapterSUDAD"]),
        .library(name: "SUDM-carty", targets: ["SUDMCartyIntegration"]),
        .library(name: "SUDM-admob", targets: ["SUDMAdmobIntegration"]),
        .library(name: "SUDM-max", targets: ["SUDMMaxIntegration"]),
        .library(name: "SUDM-topon", targets: ["SUDMTopOnIntegration"]),
        .library(name: "SUDM-gdt", targets: ["SUDMGDTIntegration"]),
        .library(name: "SUDM-gromore", targets: ["SUDMGroMoreIntegration"]),
        .library(
            name: "SUDM-china",
            targets: ["SUDAD", "SUDMAdapterSUDAD", "SUDMTakuIntegration"]
        ),
        .library(
            name: "SUDM-global",
            targets: [
                "SUDMCartyIntegration",
                "SUDMAdmobIntegration",
                "SUDMMaxIntegration",
                "SUDMTopOnIntegration"
            ]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/SUD-GLOBAL/sud-core-ios.git", exact: "3.2.0"),
        .package(url: "https://github.com/cartysdk/Carty-swift-package-manager.git", exact: "1.10.0"),
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", exact: "13.7.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", exact: "13.6.3"),
        .package(url: "https://github.com/GDT-Mobile-SDK/GDTMobSDK-Swift-Package.git", exact: "4.16.20"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "7.8.15"),
    ],
    targets: [
        .target(
            name: "SUDMIntegration",
            dependencies: [
                "SUDM",
                .product(name: "SUDCore", package: "sud-core-ios")
            ],
            linkerSettings: [
                .linkedLibrary("sqlite3"),
                .linkedLibrary("c++")
            ]
        ),
        .target(
            name: "SUDMCartyIntegration",
            dependencies: [
                "SUDMIntegration",
                "SUDMAdapterCarty",
                .product(name: "CartySDK", package: "carty-swift-package-manager")
            ]
        ),
        .target(
            name: "SUDMAdmobIntegration",
            dependencies: [
                "SUDMIntegration",
                "SUDMAdapterAdmob",
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads")
            ]
        ),
        .target(
            name: "SUDMMaxIntegration",
            dependencies: [
                "SUDMIntegration",
                "SUDMAdapterMax",
                .product(name: "AppLovinSDK", package: "applovin-max-swift-package")
            ]
        ),
        .target(
            name: "SUDMTopOnIntegration",
            dependencies: [
                "SUDMIntegration",
                "SUDMAdapterTopOn",
                "AnyThinkSDK",
                "AnyThinkAdmobAdapter",
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads")
            ],
            linkerSettings: [
                .linkedLibrary("z"),
                .linkedLibrary("xml2"),
                .linkedLibrary("resolv")
            ]
        ),
        .target(
            name: "SUDMTakuIntegration",
            dependencies: [
                "SUDMIntegration",
                "SUDMAdapterTaku",
                "TakuSDK",
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads")
            ],
            linkerSettings: [
                .linkedLibrary("z"),
                .linkedLibrary("xml2"),
                .linkedLibrary("resolv")
            ]
        ),
        .target(
            name: "SUDMGDTIntegration",
            dependencies: [
                "SUDMIntegration",
                "SUDMAdapterGDT",
                .product(name: "GDTMobSDK", package: "gdtmobsdk-swift-package")
            ]
        ),
        .target(
            name: "SUDMGroMoreIntegration",
            dependencies: [
                "SUDMIntegration",
                "SUDMAdapterGroMore",
                .product(name: "BUAdSDK", package: "ads-cn"),
                .product(name: "CSJMediation", package: "ads-cn")
            ]
        ),
        .binaryTarget(name: "SUDM", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDM/spm/SUDM.xcframework.zip", checksum: "c6f19c6001049983cc4f998fa9b475f9dee54be37dbeb2ae547a4d46be156aeb"),
        .binaryTarget(name: "SUDAD", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDM/spm/SUDAD.xcframework.zip", checksum: "099f89ff1bea6a74235f9247affe52ae4f5537a7746421d2af3193594f19112e"),
        .binaryTarget(name: "SUDMAdapterSUDAD", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDM/spm/SUDMAdapterSUDAD.xcframework.zip", checksum: "2a31f2c8c2053c61f02c778fa81722e01d3cca8419875235941508a9dbdd675e"),
        
        .binaryTarget(name: "SUDMAdapterCarty", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDM/spm/SUDMAdapterCarty.xcframework.zip", checksum: "c7527158f6f2e3a14ad5aea474a31507e4e4177a586aea0895b99c17ee52f18f"),
        .binaryTarget(name: "SUDMAdapterAdmob", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDM/spm/SUDMAdapterAdmob.xcframework.zip", checksum: "0e1b6fc900f9b267ee4a0e6300841c50c5a41e1e69e30aefc07f16bab8323e88"),
        .binaryTarget(name: "SUDMAdapterMax", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDM/spm/SUDMAdapterMax.xcframework.zip", checksum: "9ac26c23e8f3027fdc7429cb857bd5495adf167e3f7426cf1d5a975ca88d487c"),
        .binaryTarget(name: "SUDMAdapterTopOn", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDM/spm/SUDMAdapterTopOn.xcframework.zip", checksum: "0bd3959b95b54b180033e4138de94e9ba630458693a9ffb6ea6c6ed5651a70ad"),
        .binaryTarget(name: "SUDMAdapterTaku", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDM/spm/SUDMAdapterTaku.xcframework.zip", checksum: "79386b0b4efb049256836b09371b523dc9733f09f569503270be6cb759013f37"),
        .binaryTarget(name: "SUDMAdapterGDT", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDMAdapterGDT.xcframework.zip", checksum: "0000000000000000000000000000000000000000000000000000000000000000"),
        .binaryTarget(name: "SUDMAdapterGroMore", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDMAdapterGroMore.xcframework.zip", checksum: "0000000000000000000000000000000000000000000000000000000000000000"),
        .binaryTarget(
            name: "TakuSDK",
            path: "Frameworks/Taku-6.5.90.xcframework.zip"
        ),
        .binaryTarget(
            name: "AnyThinkSDK",
            path: "Frameworks/AnyThinkSDK-6.5.90.xcframework.zip"
        ),
        .binaryTarget(
            name: "AnyThinkAdmobAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/TPN_Release/iosnetwork_2/AnyThinkAdmobAdapter/13.7.0.2.0/AnyThinkAdmobAdapter-13.7.0.2.0.zip",
            checksum: "d2625504fc0306f68c638a074d63f7b7eb99400dbf8b5da4ea7792fd36bd138d"
        )
    ]
)
