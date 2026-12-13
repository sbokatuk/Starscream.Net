# Starscream.Net

Starscream.Net 4.0.8.1 binds Starscream 4.0.8 for .NET 7 and .NET 8 on iOS and Mac Catalyst. Install `Starscream.Net` in a multi-targeted project or reference `Starscream.Net.iOS` or `Starscream.Net.Mac` in a platform project. The platform packages contain the original managed namespaces and assemblies. Their XCFramework includes the iOS device, iOS simulator and Mac Catalyst slices and the upstream privacy manifest.

Build on a Mac with Xcode and the .NET 8 iOS and Mac Catalyst workloads. Run `./Scripts/build.sc.sh` to compile the native frameworks and pack the three NuGets into `NugetPackages/`.

[Upstream release](https://github.com/daltoniam/Starscream/releases/tag/4.0.8)
