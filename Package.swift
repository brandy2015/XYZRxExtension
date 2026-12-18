// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "XYZRxExtension",
    platforms: [.iOS(.v18)],
    products: [.library(name: "XYZRxExtension", targets: ["XYZRxExtension"])],
    dependencies: [.package(url: "https://github.com/ReactiveX/RxSwift.git", "6.9.0"..<"6.10.0")],
    targets: [.target(
        name: "XYZRxExtension",
        dependencies: [.product(name: "RxSwift", package: "RxSwift"), .product(name: "RxCocoa", package: "RxSwift")],
        path: "XYZRxExtension/Source"
    )],
    swiftLanguageModes: [.v6]
)
