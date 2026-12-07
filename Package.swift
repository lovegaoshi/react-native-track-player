// swift-tools-version: 6.0

// Swift Package Manager manifest consumed by React Native's SwiftPM autolinking
// (`npx react-native spm`, React Native 0.88+). CocoaPods keeps using
// react-native-track-player.podspec and is unaffected by this file.
//
// The autolinker references this package through a symlink at
// `<app>/build/generated/autolinking/libs/react_native_track_player`, and
// SwiftPM resolves the relative `.package(path:)` entries below against that
// symlink. They point at the app's prebuilt React Native and codegen packages,
// so they do not resolve in a bare clone of this repository.

import Foundation
import PackageDescription

let reactHeaders: [Target.Dependency] = [
    .product(name: "ReactHeaders", package: "ReactNative"),
    .product(name: "ReactNativeHeaders", package: "ReactNative"),
    .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
    .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
]

// SwiftPM treats every file under a target's path as either a source, a
// resource, or something to exclude. These helpers list the entries each target
// does not own so a root-level manifest can coexist with CocoaPods artifacts.
let usedRootEntries: Set<String> = ["ios", "spm-support", "spm-headers", "Package.swift"]
let unusedRootEntries = try! FileManager.default.contentsOfDirectory(atPath: Context.packageDirectory)
    .filter { !usedRootEntries.contains($0) }
    .sorted()

let iosDirectory = URL(fileURLWithPath: Context.packageDirectory).appendingPathComponent("ios")
let iosEntries = try! FileManager.default.subpathsOfDirectory(atPath: iosDirectory.path)

func unusedIosEntries(sourceExtensions: Set<String>) -> [String] {
    iosEntries.filter { entry in
        let url = iosDirectory.appendingPathComponent(entry)
        if url.pathExtension == "xcodeproj" { return true }
        let isFile = try! url.resourceValues(forKeys: [.isRegularFileKey]).isRegularFile == true
        return isFile && !sourceExtensions.contains(url.pathExtension)
    }
    .map { "ios/" + $0 }
    .sorted()
}

// The Swift target owns every Swift file under `ios/RNTrackPlayer` plus the
// SPM-only imports file. `ios/Example` and `ios/SwiftAudioEx` are standalone
// projects/packages and must not be compiled into this module.
let unusedSwiftIosEntries = unusedIosEntries(sourceExtensions: ["swift"])
    .filter { !$0.hasPrefix("ios/Example/") && !$0.hasPrefix("ios/SwiftAudioEx/") }

// The ObjC++ bridge owns exactly one file. Everything else under `ios/` is
// excluded so the two targets never claim the same source.
let bridgeSource = "ios/RNTrackPlayer/TrackPlayer.mm"
let unusedBridgeIosEntries = unusedIosEntries(sourceExtensions: []).filter { $0 != bridgeSource }

let package = Package(
    name: "react_native_track_player",
    platforms: [.iOS("15.1")],
    products: [
        .library(
            name: "react_native_track_player",
            targets: ["react_native_track_player", "RNTrackPlayerBridge"]
        ),
    ],
    dependencies: [
        // Resolved through React Native's generated autolinking `libs` symlink.
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
        // Vendored audio engine. CocoaPods compiles ios/SwiftAudioEx through the
        // podspec; SwiftPM builds it as a separate local package.
        .package(name: "SwiftAudioEx", path: "ios/SwiftAudioEx"),
    ],
    targets: [
        // Swift cannot share a target with Objective-C++, so all of the
        // library's Swift sources live here. The vendored audio engine is a
        // separate local package that this target depends on.
        .target(
            name: "react_native_track_player",
            dependencies: [
                .product(name: "SwiftAudioEx", package: "SwiftAudioEx"),
            ] + reactHeaders,
            path: ".",
            exclude: unusedRootEntries + ["spm-headers", "ios/Example", "ios/SwiftAudioEx"]
                + unusedSwiftIosEntries,
            sources: ["ios", "spm-support"]
        ),
        // The TurboModule bridge imports the Swift module above via
        // `@import react_native_track_player;` (see TrackPlayer.mm).
        .target(
            name: "RNTrackPlayerBridge",
            dependencies: [
                .target(name: "react_native_track_player"),
            ] + reactHeaders,
            path: ".",
            exclude: unusedRootEntries + ["spm-support"] + unusedBridgeIosEntries,
            sources: [bridgeSource],
            publicHeadersPath: "spm-headers/public",
            cSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                .define("RNTP_SPM", to: "1"),
            ],
            cxxSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                .define("RNTP_SPM", to: "1"),
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ]
        ),
    ],
    swiftLanguageModes: [.v5],
    cxxLanguageStandard: .cxx20
)
