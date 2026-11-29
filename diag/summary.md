# run 46254414510
ROOT=/tmp/src/CarWithin

## xcodebuild -list
Command line invocation:
    /Applications/Xcode_26.6.app/Contents/Developer/usr/bin/xcodebuild -list -project TDSCarKit.xcodeproj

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
827:/tmp/src/CarWithin/App/YadeaConnection.swift:240:17: error: use of 'connect' refers to instance method rather than global function 'connect' in module 'Darwin'

## log tail
SwiftCompile normal arm64 /tmp/src/CarWithin/App/YunmoConnection.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/App/YunmoProtocol.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/App/Zeeho62Legacy.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/App/Zeeho62MediaSize.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/App/ZeehoOutput.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSCardConfiguration.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSProtocol.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSRideRecords.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSSessionStatistics.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/AccessoryIdentity.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

SwiftCompile normal arm64 /tmp/src/CarWithin/Sources/TDSCarKitCore/AccessoryMessages.swift (in target 'TDSCarKit' from project 'TDSCarKit')
    cd /tmp/src/CarWithin
    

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
    

** BUILD FAILED **


The following build commands failed:
	SwiftCompile normal arm64 Compiling\ WiFiPresetStore.swift,\ YadeaConnection.swift,\ YadeaKeyMap.swift,\ YadeaProtocol.swift,\ YunmoConnection.swift,\ YunmoProtocol.swift,\ Zeeho62Legacy.swift,\ Zeeho62MediaSize.swift,\ ZeehoOutput.swift,\ ANTBMSCardConfiguration.swift,\ ANTBMSProtocol.swift,\ ANTBMSRideRecords.swift,\ ANTBMSSessionStatistics.swift,\ AccessoryIdentity.swift,\ AccessoryMessages.swift,\ Advertisement.swift,\ AnnexB.swift,\ AudioStream.swift,\ BLEFrame.swift,\ BMSExperience.swift,\ BMSFamily.swift,\ BMSFieldCapabilities.swift /tmp/src/CarWithin/App/WiFiPresetStore.swift /tmp/src/CarWithin/App/YadeaConnection.swift /tmp/src/CarWithin/App/YadeaKeyMap.swift /tmp/src/CarWithin/App/YadeaProtocol.swift /tmp/src/CarWithin/App/YunmoConnection.swift /tmp/src/CarWithin/App/YunmoProtocol.swift /tmp/src/CarWithin/App/Zeeho62Legacy.swift /tmp/src/CarWithin/App/Zeeho62MediaSize.swift /tmp/src/CarWithin/App/ZeehoOutput.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSCardConfiguration.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSProtocol.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSRideRecords.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/ANTBMSSessionStatistics.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/AccessoryIdentity.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/AccessoryMessages.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/Advertisement.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/AnnexB.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/AudioStream.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/BLEFrame.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/BMSExperience.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/BMSFamily.swift /tmp/src/CarWithin/Sources/TDSCarKitCore/BMSFieldCapabilities.swift (in target 'TDSCarKit' from project 'TDSCarKit')
	SwiftCompile normal arm64 /tmp/src/CarWithin/App/YadeaConnection.swift (in target 'TDSCarKit' from project 'TDSCarKit')
	Building project TDSCarKit with scheme TDSCarKit and configuration Release
(3 failures)

## out
total 224
-rw-r--r--  1 runner  staff     271 Nov 29 10:52 1-unpack.log
-rw-r--r--  1 runner  staff     315 Nov 29 10:52 2-generate.log
-rw-r--r--  1 runner  staff       3 Nov 29 10:53 3-build.exit
-rw-r--r--  1 runner  staff  101621 Nov 29 10:53 xcodebuild.log
