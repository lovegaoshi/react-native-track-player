import Foundation
import MediaPlayer

public protocol AudioPlayerEventListener: AnyObject {
    func onStateChange(_ state: AudioPlayerState)
    func onPlayWhenReadyChange(_ playWhenReady: Bool)
    func onPlaybackEnd(_ reason: PlaybackEndedReason)
    func onSecondElapse(_ seconds: TimeInterval)
    func onFail(_ error: Error?)
    func onSeek(seconds: Double, didFinish: Bool)
    func onUpdateDuration(_ duration: Double)
    func onReceiveCommonMetadata(_ metadata: [AVMetadataItem])
    func onReceiveChapterMetadata(_ metadata: [AVTimedMetadataGroup])
    func onReceiveTimedMetadata(_ metadata: [AVTimedMetadataGroup])
    func onDidRecreateAVPlayer()
    func onCurrentItemChanged(
        item: AudioItem?,
        index: Int?,
        lastItem: AudioItem?,
        lastIndex: Int?,
        lastPosition: Double?
    )
}

public extension AudioPlayerEventListener {
    func onStateChange(_ state: AudioPlayerState) {}
    func onPlayWhenReadyChange(_ playWhenReady: Bool) {}
    func onPlaybackEnd(_ reason: PlaybackEndedReason) {}
    func onSecondElapse(_ seconds: TimeInterval) {}
    func onFail(_ error: Error?) {}
    func onSeek(seconds: Double, didFinish: Bool) {}
    func onUpdateDuration(_ duration: Double) {}
    func onReceiveCommonMetadata(_ metadata: [AVMetadataItem]) {}
    func onReceiveChapterMetadata(_ metadata: [AVTimedMetadataGroup]) {}
    func onReceiveTimedMetadata(_ metadata: [AVTimedMetadataGroup]) {}
    func onDidRecreateAVPlayer() {}
    func onCurrentItemChanged(
        item: AudioItem?,
        index: Int?,
        lastItem: AudioItem?,
        lastIndex: Int?,
        lastPosition: Double?
    ) {}
}

public final class NoOpAudioPlayerEventListener: AudioPlayerEventListener {
    public init() {}
}
