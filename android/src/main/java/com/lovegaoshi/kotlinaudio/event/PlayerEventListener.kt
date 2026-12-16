package com.lovegaoshi.kotlinaudio.event

import androidx.annotation.OptIn
import androidx.media3.common.MediaMetadata
import androidx.media3.common.Metadata
import androidx.media3.common.util.UnstableApi
import com.lovegaoshi.kotlinaudio.models.AudioItemTransitionReason
import com.lovegaoshi.kotlinaudio.models.AudioPlayerState
import com.lovegaoshi.kotlinaudio.models.MediaSessionCallback
import com.lovegaoshi.kotlinaudio.models.PlayWhenReadyChangeData
import com.lovegaoshi.kotlinaudio.models.PlaybackError
import com.lovegaoshi.kotlinaudio.models.PositionChangedReason

interface PlayerEventListener {
    fun onStateChange(state: AudioPlayerState) {}
    fun onPlayWhenReadyChange(data: PlayWhenReadyChangeData) {}
    fun onPlaybackError(error: PlaybackError) {}
    fun onAudioItemTransition(reason: AudioItemTransitionReason?) {}
    fun onPositionChanged(reason: PositionChangedReason?) {}
    fun onCommonMetadata(metadata: MediaMetadata) {}
    @OptIn(UnstableApi::class)
    fun onTimedMetadata(metadata: Metadata) {}
    fun onPlayerActionTriggeredExternally(callback: MediaSessionCallback) {}

    object NoOp : PlayerEventListener
}
