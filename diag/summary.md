# run 46502277171
ROOT=/tmp/src/CarWithin

## xcodebuild -list
Command line invocation:
    /Applications/Xcode_16.4.app/Contents/Developer/usr/bin/xcodebuild -list -project TDSCarKit.xcodeproj

Information about project "TDSCarKit":
    Targets:
        TDSCarKit

    Build Configurations:
        Debug
        Release

    If no build configuration is specified and -scheme is not passed then "Release" is used.

    Schemes:
        TDSCarKit


## error lines
762:/tmp/src/CarWithin/App/YadeaProtocol.swift:88:16: error: the compiler is unable to type-check this expression in reasonable time; try breaking up the expression into distinct sub-expressions

## log tail

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/Advertisement.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/AnnexB.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/AudioStream.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/BLEFrame.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/BMSExperience.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/BMSFamily.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/BMSFieldCapabilities.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftDriverJobDiscovery normal arm64 Compiling BMSJBDJK.swift, BMSLanbao.swift, BMSLuXing.swift, BMSReadOnlyProtocol.swift, BMSYanYang.swift, Binary.swift, DiscoveryEvidence.swift, IAP2.swift, Localization.swift, MFiSAP.swift, NinebotVehicleSelection.swift, OPACK.swift, PairSetup.swift, Pairing.swift, RTSP.swift, ScreenStream.swift, V2Crypto.swift, VehicleAuthenticationAttempts.swift, VehicleBLEFrame.swift, VehicleNavigationPolicy.swift, Addition.swift, BigInt.swift (in target 'TDSCarKit' from project 'TDSCarKit')

note: Disabling previews because SWIFT_VERSION is set and SWIFT_OPTIMIZATION_LEVEL=-O, expected -Onone (in target 'TDSCarKit' from project 'TDSCarKit')
** BUILD FAILED **


The following build commands failed:
	SwiftCompile normal arm64 Compiling\ YadeaAutoStart.swift,\ YadeaConnection.swift,\ YadeaKeyMap.swift,\ YadeaProtocol.swift,\ YunmoConnection.swift,\ YunmoProtocol.swift,\ Zeeho62Legacy.swift,\ Zeeho62MediaSize.swift,\ ZeehoOutput.swift,\ ANTBMSCardConfiguration.swift,\ ANTBMSProtocol.swift,\ ANTBMSRideRecords.swift,\ ANTBMSSessionStatistics.swift,\ AccessoryIdentity.swift,\ AccessoryMessages.swift,\ Advertisement.swift,\ AnnexB.swift,\ AudioStream.swift,\ BLEFrame.swift,\ BMSExperience.swift,\ BMSFamily.swift,\ BMSFieldCapabilities.swift /tmp/src/CarWithin/App/YadeaAutoStart.swift /tmp/src/CarWithin/App/YadeaConnection.swift /tmp/src/CarWithin/App/YadeaKeyMap.swift /tmp/src/CarWithin/App/YadeaProtocol.swift /tmp/src/CarWithin/App/YunmoConnection.swift /tmp/src/CarWithin/App/YunmoProtocol.swift /tmp/src/CarWithin/App/Zeeho62Legacy.swift /tmp/src/CarWithin/App/Zeeho62MediaSize.swift /tmp/src/CarWithin/App/ZeehoOutput.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSCardConfiguration.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSProtocol.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSRideRecords.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSSessionStatistics.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/AccessoryIdentity.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/AccessoryMessages.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/Advertisement.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/AnnexB.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/AudioStream.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/BLEFrame.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/BMSExperience.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/BMSFamily.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/BMSFieldCapabilities.swift (in target 'TDSCarKit' from project 'TDSCarKit')
	SwiftCompile normal arm64 /tmp/src/CarWithin/App/YadeaProtocol.swift (in target 'TDSCarKit' from project 'TDSCarKit')
	Building project TDSCarKit with scheme TDSCarKit and configuration Release
(3 failures)

## out
total 208
-rw-r--r--  1 runner  staff    271 Nov 30 20:05 1-unpack.log
-rw-r--r--  1 runner  staff    313 Nov 30 20:05 2-generate.log
-rw-r--r--  1 runner  staff      3 Nov 30 20:09 3-build.exit
-rw-r--r--  1 runner  staff  91405 Nov 30 20:09 xcodebuild.log
