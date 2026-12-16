#!/bin/sh
# Rebuilds the simulator slice of IGolfViewer3D.xcframework as an empty
# placeholder dylib.
#
# The vendor ships IGolfViewer3D for devices (arm64) and the Intel simulator
# only, so an Apple silicon simulator build had nothing to link. The plugin
# compiles every IGolfViewer3D call out on the simulator, but CocoaPods still
# links and embeds each vendored framework unconditionally, so the slice it
# picks there is this empty library: nothing in it is ever called.
set -eu

cd "$(dirname "$0")/../IGolfViewer3D.xcframework"
slice=ios-arm64_x86_64-simulator/IGolfViewer3D.framework
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

rm -rf ios-*-simulator
mkdir -p "$slice"
: > "$work/empty.c"
xcrun --sdk iphonesimulator clang -dynamiclib \
  -arch arm64 -arch x86_64 -mios-simulator-version-min=15.6 \
  -install_name @rpath/IGolfViewer3D.framework/IGolfViewer3D \
  -o "$slice/IGolfViewer3D" "$work/empty.c"

cat > "$slice/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>CFBundleDevelopmentRegion</key>
	<string>en</string>
	<key>CFBundleExecutable</key>
	<string>IGolfViewer3D</string>
	<key>CFBundleIdentifier</key>
	<string>l1.IGolfViewer3D</string>
	<key>CFBundleInfoDictionaryVersion</key>
	<string>6.0</string>
	<key>CFBundleName</key>
	<string>IGolfViewer3D</string>
	<key>CFBundlePackageType</key>
	<string>FMWK</string>
	<key>CFBundleShortVersionString</key>
	<string>1.0</string>
	<key>CFBundleSupportedPlatforms</key>
	<array>
		<string>iPhoneSimulator</string>
	</array>
	<key>CFBundleVersion</key>
	<string>1</string>
	<key>MinimumOSVersion</key>
	<string>15.6</string>
</dict>
</plist>
PLIST

cat > Info.plist <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>AvailableLibraries</key>
	<array>
		<dict>
			<key>BinaryPath</key>
			<string>IGolfViewer3D.framework/IGolfViewer3D</string>
			<key>LibraryIdentifier</key>
			<string>ios-arm64_x86_64-simulator</string>
			<key>LibraryPath</key>
			<string>IGolfViewer3D.framework</string>
			<key>SupportedArchitectures</key>
			<array>
				<string>arm64</string>
				<string>x86_64</string>
			</array>
			<key>SupportedPlatform</key>
			<string>ios</string>
			<key>SupportedPlatformVariant</key>
			<string>simulator</string>
		</dict>
		<dict>
			<key>BinaryPath</key>
			<string>IGolfViewer3D.framework/IGolfViewer3D</string>
			<key>LibraryIdentifier</key>
			<string>ios-arm64</string>
			<key>LibraryPath</key>
			<string>IGolfViewer3D.framework</string>
			<key>SupportedArchitectures</key>
			<array>
				<string>arm64</string>
			</array>
			<key>SupportedPlatform</key>
			<string>ios</string>
		</dict>
	</array>
	<key>CFBundlePackageType</key>
	<string>XFWK</string>
	<key>XCFrameworkFormatVersion</key>
	<string>1.0</string>
</dict>
</plist>
PLIST
