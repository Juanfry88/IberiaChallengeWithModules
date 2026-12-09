// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let settings: [SwiftSetting] = [.enableUpcomingFeature("ApproachableConcurrency")]
let package = Package(
    name: "Modules",
    platforms: [.iOS("18.6")],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(name: "Domain", targets: ["Domain"]),
        .library(name: "Data", targets: ["Data"]),
        .library(name: "Presentation", targets: ["Presentation"]),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(name: "Domain", swiftSettings: settings),
        .target(name: "Data", dependencies: ["Domain"], swiftSettings: settings),
        .target(name: "Presentation", dependencies: ["Domain"], swiftSettings: settings),
        //.target(name: "Modules", swiftSettings: [.enableUpcomingFeature("ApproachableConcurrency"),]),
        
        .testTarget(name: "DomainTests", dependencies: ["Domain"], swiftSettings: settings),
        .testTarget(name: "DataTests", dependencies: ["Data"], swiftSettings: settings),
        .testTarget(name: "PresentationTests", dependencies: ["Presentation"], swiftSettings: settings),
        //.testTarget(name: "ModulesTests", dependencies: ["Modules"], swiftSettings: [.enableUpcomingFeature("ApproachableConcurrency")]),
    ]
)
