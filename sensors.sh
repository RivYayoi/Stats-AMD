#!/bin/zsh -ef
clang -mmacosx-version-min=12.0 -fobjc-arc -fmodules -c Modules/Sensors/reader.m -o ../reader.o
swiftc -swift-version 5 -target x86_64-apple-macosx12.0 -O -whole-module-optimization -parse-as-library -I .. -F /Applications/Stats.app/Contents/Frameworks -import-objc-header Modules/Sensors/bridge.h -module-name Sensors -emit-library Modules/Sensors/*.swift SMC/smc.swift ../reader.o -framework Kit -lIOReport -Xlinker -install_name -Xlinker @rpath/Sensors.framework/Versions/A/Sensors -o ../Sensors
