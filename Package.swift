// swift-tools-version: 5.6
import PackageDescription

let package = Package(
    name: "SUDM",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "SUDM", targets: ["SUDMIntegration"]),
        .library(name: "SUDM-sudad", targets: ["SUDMIntegration", "SUDAD", "SUDMAdapterSUDAD"]),
        .library(name: "SUDM-fake", targets: ["SUDMIntegration", "SUDMAdapterFake"]),
        .library(name: "SUDM-carty", targets: ["SUDMCartyIntegration"]),
        .library(name: "SUDM-admob", targets: ["SUDMAdmobIntegration"]),
        .library(name: "SUDM-max", targets: ["SUDMMaxIntegration"]),
        .library(name: "SUDM-topon", targets: ["SUDMTopOnIntegration"]),
        .library(
            name: "SUDM-china",
            targets: ["SUDMAdapterFake", "SUDAD", "SUDMAdapterSUDAD", "SUDMTakuIntegration"]
        ),
        .library(
            name: "SUDM-global",
            targets: [
                "SUDMAdapterFake",
                "SUDMCartyIntegration",
                "SUDMAdmobIntegration",
                "SUDMMaxIntegration",
                "SUDMTopOnIntegration"
            ]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/SUD-GLOBAL/sud-core-ios.git", exact: "3.0.0"),
        .package(url: "https://github.com/cartysdk/Carty-swift-package-manager.git", exact: "1.10.0"),
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", exact: "13.7.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", exact: "13.6.3"),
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
        .binaryTarget(name: "SUDM", path: "Frameworks/SUDM.xcframework.zip"),
        .binaryTarget(name: "SUDAD", path: "Frameworks/SUDAD.xcframework.zip"),
        .binaryTarget(name: "SUDMAdapterSUDAD", path: "Frameworks/SUDMAdapterSUDAD.xcframework.zip"),
        .binaryTarget(name: "SUDMAdapterFake", path: "Frameworks/SUDMAdapterFake.xcframework.zip"),
        .binaryTarget(
            name: "SUDMAdapterCarty",
            path: "Frameworks/SUDMAdapterCarty.xcframework.zip"
        ),
        .binaryTarget(
            name: "SUDMAdapterAdmob",
            path: "Frameworks/SUDMAdapterAdmob.xcframework.zip"
        ),
        .binaryTarget(
            name: "SUDMAdapterMax",
            path: "Frameworks/SUDMAdapterMax.xcframework.zip"
        ),
        .binaryTarget(
            name: "SUDMAdapterTopOn",
            path: "Frameworks/SUDMAdapterTopOn.xcframework.zip"
        ),
        .binaryTarget(
            name: "SUDMAdapterTaku",
            path: "Frameworks/SUDMAdapterTaku.xcframework.zip"
        ),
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
