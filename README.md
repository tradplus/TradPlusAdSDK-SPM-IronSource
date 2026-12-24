# TradPlus IronSource Adapter Swift Package

Swift Package Manager support for the TradPlus IronSource adapter (15.21.0).

## Installation

```text
https://github.com/tradplus/TradPlusAdSDK-SPM-IronSource.git
```

```swift
.package(url: "https://github.com/tradplus/TradPlusAdSDK-SPM-IronSource.git", .upToNextMinor(from: "15.21.0"))
```

Third-party dependency: IronSource SDK `9.8.0`. Minimum iOS 12.

## Notes

- In Xcode, select **Up to Next Minor Version** starting at `15.21.0` for this adapter and the main SDK.
- **Required:** add `$(inherited) -ObjC` to the app target's `Other Linker Flags` for both Debug and Release configurations.
- Adapter classes are discovered by name at runtime. Without `-ObjC`, the app may build successfully while adapter classes are omitted from the executable.
