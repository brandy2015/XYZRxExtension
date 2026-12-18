# XYZRxExtension SwiftPM support / 支持说明
iOS/iPadOS 18+; Swift 6 language mode; Swift tools 6.2+. In Xcode add https://github.com/brandy2015/XYZRxExtension.git and select `main` then product `XYZRxExtension`.

```swift
.package(url: "https://github.com/brandy2015/XYZRxExtension.git", branch: "main")
.product(name: "XYZRxExtension", package: "XYZRxExtension")
// source:
import XYZRxExtension
```

- Uses RxSwift and RxCocoa from the same RxSwift 6.9.x release. The M6-2 consumer resolved 6.9.1. Coordinate this range with all other Rx packages in the app.
- UIKit/MapKit delegate access stays on MainActor. Photo saving isolates the identifier with a mutex and delivers observer callbacks on Rx MainScheduler.
- 宿主按实际用法提供照片和定位权限说明。保留 CocoaPods podspec，同一目标不要重复链接 Pods 和 SPM。
- Swift 6 consumer compiled on Xcode 27.3 and iOS 27.3 SDK with iOS 18.0 deployment target. Map events, photo permissions/saves, real iOS 18, full CocoaPods regression, hosted CI and release archive are not validated.

## Distribution policy

Only SwiftPM on `main` is maintained. Prior CocoaPods releases and tags are unchanged; [pre-cutover source](https://github.com/brandy2015/XYZRxExtension/tree/b994a58af416a8d728aad6e1675cc7c402b87946). No CocoaPods release is part of this cutover.
