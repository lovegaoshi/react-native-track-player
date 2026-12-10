import React from 'react';
import { StyleSheet, TouchableWithoutFeedback, View } from 'react-native';
import TrackPlayer, { usePlaybackState } from 'react-native-track-player';
import FontAwesome6 from '@react-native-vector-icons/fontawesome6/static';

import { PlaybackError } from './PlaybackError';
import { PlayPauseButton } from './PlayPauseButton';

const performSkipToNext = () => TrackPlayer.fadeOutNext();
const performSkipToPrevious = () => TrackPlayer.fadeOutPrevious();

export const PlayerControls: React.FC = () => {
  const playback = usePlaybackState();
  return (
    <View style={styles.container}>
      <View style={styles.row}>
        <TouchableWithoutFeedback onPress={performSkipToPrevious}>
          <FontAwesome6
            name={'backward'}
            iconStyle="solid"
            size={30}
            color={'white'}
          />
        </TouchableWithoutFeedback>
        <PlayPauseButton />
        <TouchableWithoutFeedback onPress={performSkipToNext}>
          <FontAwesome6
            name={'forward'}
            iconStyle="solid"
            size={30}
            color={'white'}
          />
        </TouchableWithoutFeedback>
      </View>
      <View style={styles.row}>
        <TouchableWithoutFeedback
          onPress={() => TrackPlayer.crossFadePrepare(false, 10)}
        >
          <FontAwesome6
            name={'rotate'}
            iconStyle="solid"
            size={30}
            color={'white'}
          />
        </TouchableWithoutFeedback>
        <TouchableWithoutFeedback
          onPress={() => TrackPlayer.crossFade(2000, 20, 1, 0)}
        >
          <FontAwesome6
            name={'forward-fast'}
            iconStyle="solid"
            size={30}
            color={'white'}
          />
        </TouchableWithoutFeedback>
      </View>
      <PlaybackError
        error={'error' in playback ? playback.error.message : undefined}
      />
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    width: '100%',
  },
  row: {
    flexDirection: 'row',
    justifyContent: 'space-evenly',
    alignItems: 'center',
  },
});
