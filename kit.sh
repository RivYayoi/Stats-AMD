#!/bin/zsh -ef
echo "module StatsDB { header \"$PWD/Kit/lldb/lldb.h\" export * }" > ../module.modulemap
sed -i '' '1i\
import StatsDB
' Kit/plugins/DB.swift
swiftc -swift-version 5 -target x86_64-apple-macosx12.0 -I .. -emit-module -emit-module-path ../Kit.swiftmodule -module-name Kit Kit/**/*.swift SMC/Helper/protocol.swift SMC/smc.swift
