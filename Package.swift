// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "YandexMobileAdsAdQualityPackage",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(
            name: "YandexMobileAdsAdQuality",
            targets: ["YandexMobileAdsAdQualityWrapper"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/yandexmobile/yandex-ads-sdk-ios", .upToNextMinor(from: "8.6.0")),
        .package(url: "https://github.com/GeoEdgeSDK/AppHarbrSDK.git", exact: "1.38.2")
    ],
    targets: [
        .target(
            name: "YandexMobileAdsAdQualityWrapper",
            dependencies: [
                .target(name: "YandexMobileAdsAdQuality"),
                .product(name: "YandexMobileAds", package: "yandex-ads-sdk-ios"),
                .product(name: "AppHarbrSDK", package: "AppHarbrSDK")
            ]
        ),
        .binaryTarget(
            name: "YandexMobileAdsAdQuality",
            url: "https://ads-mobile-sdk.s3.yandex.net/Yandex/YandexMobileAdsAdQuality/1.13.1/spm/9741091a-130e-4225-a677-01fafe3b2129.zip",
            checksum: "b127608a56685e2e14ac07ca7b870932d11da8bcb9a4e4b9cda92928143fd418"
        )
    ]
)
