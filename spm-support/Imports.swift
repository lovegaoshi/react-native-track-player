// CocoaPods compiles the vendored SwiftAudioEx sources into the same module as
// this library and exposes React/UIKit through the pod's bridging header. Under
// SwiftPM those are separate modules, so re-export them for every Swift file in
// the `react_native_track_player` target. This file lives outside `ios/`, so it
// is only compiled by SwiftPM.
@_exported import SwiftAudioEx
@_exported import AVFoundation
@_exported import MediaPlayer
@_exported import UIKit
