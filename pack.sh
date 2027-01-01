#!/bin/zsh -ef
app="$PWD/../Stats AMD.app"
old=/Applications/Stats.app
test "$(plutil -extract CFBundleShortVersionString raw "$old/Contents/Info.plist")" = 3.1.6
codesign --verify --deep --strict "$old"
test ! -e "$app"
mkdir -p "$app/Contents"
for piece in MacOS Frameworks Resources Info.plist PkgInfo; do
    ditto "$old/Contents/$piece" "$app/Contents/$piece"
done
p="$app/Contents/Info.plist"
plutil -replace CFBundleIdentifier -string local.hackmac.StatsAMD "$p"
plutil -replace CFBundleName -string 'Stats AMD' "$p"
plutil -remove SMPrivilegedExecutables "$p"
f="$app/Contents/Frameworks/Sensors.framework"
cp ../Sensors "$f/Versions/A/Sensors"
cp LICENSE "$app/Contents/Resources/Stats-LICENSE.txt"
codesign --force -s - "$f"
codesign --force -s - "$app"
codesign --verify --deep --strict "$app"
