; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
;  
; By agreeing to this license you and any business entity you represent are 
; legally bound to the AllBinary Open License Version 1 legal agreement. 
;  
; You may obtain the AllBinary Open License Version 1 legal agreement from 
; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;  
; Created By: Travis Berthelot 
;   
; Generated Code Do Not Modify
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NullAudioFormat []
  (setv #^ AudioFormat NULL_AUDIO_FORMAT None))

; from javax.sound.sampled.AudioFormat import AudioFormat
(defn _NullAudioFormat_NULL_AUDIO_FORMAT []
  (import javax.sound.sampled.AudioFormat [AudioFormat])
  (return (AudioFormat AudioFormat.Encoding.PCM_UNSIGNED 0.0 0 0 0 0.0 False)))

(lazy_static NullAudioFormat "NULL_AUDIO_FORMAT" _NullAudioFormat_NULL_AUDIO_FORMAT)

