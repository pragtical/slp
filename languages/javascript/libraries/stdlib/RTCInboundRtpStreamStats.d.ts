/**
 * The `RTCInboundRtpStreamStats` dictionary of the WebRTC API is used to report statistics related to the receiving end of an RTP stream on the local end of the `RTCPeerConnection`.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats)
 */
declare class RTCInboundRtpStreamStats extends RTCReceivedRtpStreamStats {

  /**
   * The `audioLevel` property of the `RTCInboundRtpStreamStats` dictionary indicates the audio level of the received (remote) track.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/audioLevel)
   */
  audioLevel: number;

  /**
   * The `bytesReceived` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of bytes received so far from this synchronization source (SSRC), not including header and padding bytes.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/bytesReceived)
   */
  bytesReceived: number;

  /**
   * The `concealedSamples` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of concealed samples for the received audio track over the lifetime of this stats object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/concealedSamples)
   */
  concealedSamples: number;

  /**
   * The `concealmentEvents` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of concealment events for the received audio track over the lifetime of this stats object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/concealmentEvents)
   */
  concealmentEvents: number;

  /**
   * Decoder implementation reported in `RTCInboundRtpStreamStats`. Check whether the value is available before using it.
   */
  decoderImplementation: string;

  /**
   * The `estimatedPlayoutTimestamp` property of the `RTCInboundRtpStreamStats` dictionary indicates the estimated playout time of this receiver's track.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/estimatedPlayoutTimestamp)
   */
  estimatedPlayoutTimestamp: DOMHighResTimeStamp;

  /**
   * Fec bytes received reported in `RTCInboundRtpStreamStats`. Check whether the value is available before using it.
   */
  fecBytesReceived: number;

  /**
   * The `fecPacketsDiscarded` property of the `RTCInboundRtpStreamStats` dictionary indicates the number of `RTP` Forward Error Correction (FEC) packets that have been discarded.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/fecPacketsDiscarded)
   */
  fecPacketsDiscarded: number;

  /**
   * The `fecPacketsReceived` property of the `RTCInboundRtpStreamStats` dictionary indicates how many Forward Error Correction (FEC) packets have been received by this RTP receiver from the remote peer.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/fecPacketsReceived)
   */
  fecPacketsReceived: number;

  /**
   * Fec ssrc reported in `RTCInboundRtpStreamStats`. Check whether the value is available before using it.
   */
  fecSsrc: number;

  /**
   * Fir count reported in `RTCInboundRtpStreamStats`. Check whether the value is available before using it.
   */
  firCount: number;

  /**
   * The `frameHeight` property of the `RTCInboundRtpStreamStats` dictionary indicates the height of the last decoded frame, in pixels.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/frameHeight)
   */
  frameHeight: number;

  /**
   * The `frameWidth` property of the `RTCInboundRtpStreamStats` dictionary indicates the width of the last decoded frame, in pixels.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/frameWidth)
   */
  frameWidth: number;

  /**
   * The `framesAssembledFromMultiplePackets` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of correctly decoded frames for this RTP stream that were assembled from more than one RTP packet.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/framesAssembledFromMultiplePackets)
   */
  framesAssembledFromMultiplePackets: number;

  /**
   * The `framesDecoded` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of video frames which have been decoded successfully for this media source.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/framesDecoded)
   */
  framesDecoded: number;

  /**
   * Frames dropped reported in `RTCInboundRtpStreamStats`. Check whether the value is available before using it.
   */
  framesDropped: number;

  /**
   * The `framesPerSecond` property of the `RTCInboundRtpStreamStats` dictionary indicates the number of frames decoded in the last second.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/framesPerSecond)
   */
  framesPerSecond: number;

  /**
   * The `framesReceived` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of complete frames received on this RTP stream over its lifetime.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/framesReceived)
   */
  framesReceived: number;

  /**
   * Frames rendered reported in `RTCInboundRtpStreamStats`. Check whether the value is available before using it.
   */
  framesRendered: number;

  /**
   * The `freezeCount` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of video freezes experienced by this receiver.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/freezeCount)
   */
  freezeCount: number;

  /**
   * The `headerBytesReceived` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of RTP header and padding bytes received for this synchronization source (SSRC), including those sent in retransmissions.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/headerBytesReceived)
   */
  headerBytesReceived: number;

  /**
   * The `insertedSamplesForDeceleration` property of the `RTCInboundRtpStreamStats` dictionary accumulates the difference between the number of samples received and the number of samples played out of the `jitter buffer` while audio playout is slowed down.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/insertedSamplesForDeceleration)
   */
  insertedSamplesForDeceleration: number;

  /**
   * The `jitterBufferDelay` property of the `RTCInboundRtpStreamStats` dictionary indicates the accumulated time that all audio samples and complete video frames have spent in the `jitter buffer`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/jitterBufferDelay)
   */
  jitterBufferDelay: number;

  /**
   * The `jitterBufferEmittedCount` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of audio samples and/or video frames that have come out of the `jitter buffer`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/jitterBufferEmittedCount)
   */
  jitterBufferEmittedCount: number;

  /**
   * The `jitterBufferMinimumDelay` property of the `RTCInboundRtpStreamStats` dictionary indicates the minimum `jitter buffer` delay that might be achieved given only the network characteristics such as jitter and packet loss.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/jitterBufferMinimumDelay)
   */
  jitterBufferMinimumDelay: number;

  /**
   * The `jitterBufferTargetDelay` property of the `RTCInboundRtpStreamStats` dictionary indicates the accumulated target `jitter buffer` delay, in seconds.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/jitterBufferTargetDelay)
   */
  jitterBufferTargetDelay: number;

  /**
   * The `keyFramesDecoded` property of the `RTCInboundRtpStreamStats` dictionary represents the total number of key frames successfully decoded in this RTP media stream. This includes, for example, key frames in VP8 (`6386`) or IDR-frames in H.264 (`6184`).
   */
  keyFramesDecoded: number;

  /**
   * The `lastPacketReceivedTimestamp` property of the `RTCInboundRtpStreamStats` dictionary indicates the time at which the most recently received packet arrived from this source.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/lastPacketReceivedTimestamp)
   */
  lastPacketReceivedTimestamp: DOMHighResTimeStamp;

  /**
   * The `mid` property of the `RTCInboundRtpStreamStats` dictionary is a string that contains the media id negotiated between the local and remote peers. This uniquely identifies the pairing of source and destination for the transceiver's stream.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/mid)
   */
  mid: string;

  /**
   * The `nackCount` property of the `RTCInboundRtpStreamStats` dictionary indicates the number of times the receiver sent a **NACK** packet to the sender.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/nackCount)
   */
  nackCount: number;

  /**
   * The `packetsDiscarded` property of the `RTCInboundRtpStreamStats` dictionary indicates the cumulative number of `RTP` packets that have been discarded by the `jitter buffer` due to late or early-arrival, and are hence not played out.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/packetsDiscarded)
   */
  packetsDiscarded: number;

  /**
   * The `pauseCount` property of the `RTCRemoteInboundRtpStreamStats` dictionary indicates the total number of pauses experienced by this receiver.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/pauseCount)
   */
  pauseCount: number;

  /**
   * The `playoutId` property of the `RTCInboundRtpStreamStats` dictionary indicates the `id` of the `RTCAudioPlayoutStats` object that corresponds to this stream.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/playoutId)
   */
  playoutId: string;

  /**
   * Pli count reported in `RTCInboundRtpStreamStats`. Check whether the value is available before using it.
   */
  pliCount: number;

  /**
   * The `qpSum` property of the `RTCInboundRtpStreamStats` dictionary indicates the sum of the **Quantization Parameter** (**QP**) values for every frame sent or received on the video track corresponding to this `RTCInboundRtpStreamStats` object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/qpSum)
   */
  qpSum: number;

  /**
   * The `remoteId` property of the `RTCInboundRtpStreamStats` dictionary specifies the `id` of the `RTCRemoteOutboundRtpStreamStats` object representing the remote peer's `RTCRtpSender` which is sending the media to the local peer.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/remoteId)
   */
  remoteId: string;

  /**
   * The `removedSamplesForAcceleration` property of the `RTCInboundRtpStreamStats` dictionary accumulates the difference between the number of samples played out of the `jitter buffer` and the number of samples received while audio playout is sped up.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/removedSamplesForAcceleration)
   */
  removedSamplesForAcceleration: number;

  /**
   * Retransmitted bytes received reported in `RTCInboundRtpStreamStats`. Check whether the value is available before using it.
   */
  retransmittedBytesReceived: number;

  /**
   * Retransmitted packets received reported in `RTCInboundRtpStreamStats`. Check whether the value is available before using it.
   */
  retransmittedPacketsReceived: number;

  /**
   * Rtx ssrc reported in `RTCInboundRtpStreamStats`. Check whether the value is available before using it.
   */
  rtxSsrc: number;

  /**
   * The `silentConcealedSamples` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of silent concealed samples for the received audio track over the lifetime of this stats object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/silentConcealedSamples)
   */
  silentConcealedSamples: number;

  /**
   * The `totalAssemblyTime` property of the `RTCInboundRtpStreamStats` dictionary indicates the total time spent assembling successfully decoded video frames that were transported in multiple RTP packets.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/totalAssemblyTime)
   */
  totalAssemblyTime: number;

  /**
   * The `totalAudioEnergy` property of the `RTCInboundRtpStreamStats` dictionary represents the total audio energy of a received audio track over the lifetime of this stats object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/totalAudioEnergy)
   */
  totalAudioEnergy: number;

  /**
   * The `totalDecodeTime` property of the `RTCInboundRtpStreamStats` dictionary indicates the total time spend decoding frames for this media source/stream, in seconds.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/totalDecodeTime)
   */
  totalDecodeTime: number;

  /**
   * The `totalFreezesDuration` property of the `RTCRemoteInboundRtpStreamStats` dictionary indicates the total time that the video in this stream has spent frozen, in seconds.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/totalFreezesDuration)
   */
  totalFreezesDuration: number;

  /**
   * The `totalInterFrameDelay` property of the `RTCInboundRtpStreamStats` dictionary indicates the total accumulated time between consecutively rendered frames, in seconds. It is recorded after each frame is rendered.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/totalInterFrameDelay)
   */
  totalInterFrameDelay: number;

  /**
   * The `totalPausesDuration` property of the `RTCRemoteInboundRtpStreamStats` dictionary indicates the total time that the video in this stream has spent paused, in seconds
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/totalPausesDuration)
   */
  totalPausesDuration: number;

  /**
   * The `totalProcessingDelay` property of the `RTCInboundRtpStreamStats` dictionary indicates the total accumulated time spent processing audio or video samples, in seconds.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/totalProcessingDelay)
   */
  totalProcessingDelay: number;

  /**
   * The `totalSamplesDuration` property of the `RTCRemoteInboundRtpStreamStats` dictionary indicates the total duration of all audio samples that have been received. In other words, the current duration of the track.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/totalSamplesDuration)
   */
  totalSamplesDuration: number;

  /**
   * The `totalSamplesReceived` property of the `RTCInboundRtpStreamStats` dictionary indicates the total number of samples received on this stream, including `concealedSamples`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/totalSamplesReceived)
   */
  totalSamplesReceived: number;

  /**
   * The `totalSquaredInterFrameDelay` property of the `RTCInboundRtpStreamStats` dictionary indicates the sum of the square of each inter-frame delay between consecutively rendered frames. It is recorded after each frame is rendered.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/totalSquaredInterFrameDelay)
   */
  totalSquaredInterFrameDelay: number;

  /**
   * The `trackIdentifier` property of the `RTCInboundRtpStreamStats` dictionary is a string that identifies the `MediaStreamTrack` associated with the inbound stream.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCInboundRtpStreamStats/trackIdentifier)
   */
  trackIdentifier: string;
}
