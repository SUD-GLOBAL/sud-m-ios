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
        .package(url: "https://github.com/SUD-GLOBAL/sud-core-ios.git", exact: "3.3.0"),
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
        .binaryTarget(name: "SUDM", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDM.xcframework.zip", checksum: "aea8a615614386887053ee62b7be840d09963518506456315862c098ca54c4c4"),
        .binaryTarget(name: "SUDAD", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDAD.xcframework.zip", checksum: "4b6f4b7dc2b13cb707ad5efb4a401352f80f0fbc4713e8f9b575b6d4b0c15c4f"),
        .binaryTarget(name: "SUDMAdapterSUDAD", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDMAdapterSUDAD.xcframework.zip", checksum: "be2afffa00d721e79f488a0ef1dc466d6f73e4fe6d03d8c07e2944dc6f81f954"),
        
        .binaryTarget(name: "SUDMAdapterCarty", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDMAdapterCarty.xcframework.zip", checksum: "323c51417ad0a57c3bec99de9a82b57c5014d8caa1027b5f4a0a42087de42f8e"),
        .binaryTarget(name: "SUDMAdapterAdmob", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDMAdapterAdmob.xcframework.zip", checksum: "0b6e94960e40e555840c254ce89f024034e3638f8fd4737e19ec536ff1f72ac4"),
        .binaryTarget(name: "SUDMAdapterMax", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDMAdapterMax.xcframework.zip", checksum: "815d2fa592bfc899c1a848f28660b9a5c48f5f03270cc75afed555ccff91a5c5"),
        .binaryTarget(name: "SUDMAdapterTopOn", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDMAdapterTopOn.xcframework.zip", checksum: "ac775e1d433dfdcb90e101eb28770f2d2902f3015b7c380abef63dbcc6395a10"),
        .binaryTarget(name: "SUDMAdapterTaku", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDMAdapterTaku.xcframework.zip", checksum: "09c199edf4d50976cc923232c1baf7c713a7774782dac797d8315a1400a85bea"),
        .binaryTarget(name: "SUDMAdapterGDT", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDMAdapterGDT.xcframework.zip", checksum: "a9eabbb3ae9dd6990c6247bb6bdc2ab5cb00c9045259bae71684f5e53afce75f"),
        .binaryTarget(name: "SUDMAdapterGroMore", url: "https://nexus.sud.center/repository/ios/3.x/3.3.0/SUDM/spm/SUDMAdapterGroMore.xcframework.zip", checksum: "9c8bbc2af2be3945402fc4ab38d2aad11ee390a5c46e59bdd9ef9657f0863b72"),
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
