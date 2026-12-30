;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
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
; package org.allbinary.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AudioContentTypeDataFactory []
  (setv #^ AudioContentTypeDataFactory instance None)
  (defn _init_fields [self]
    (setv self.MIME_AUDIO_TONE (AudioContentTypeData "audio/x-tone-seq"))
    (setv self.MIME_AUDIO_AMR (AudioContentTypeData "audio/amr"))
    (setv self.MIME_AUDIO_AMR_WB (AudioContentTypeData "audio/amr-wb"))
    (setv self.MIME_AUDIO_WAV (AudioContentTypeData "audio/x-wav"))
    (setv self.MIME_AUDIO_MIDI (AudioContentTypeData "audio/midi"))
    (setv self.MIME_AUDIO_SP_MIDI (AudioContentTypeData "audio/sp-midi"))
    None)
  (defn [staticmethod] getInstance []
    (return AudioContentTypeDataFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(import org.allbinary.audio.AudioContentTypeData [AudioContentTypeData])
(defn _AudioContentTypeDataFactory_instance []
  (return (AudioContentTypeDataFactory)))

(lazy_static AudioContentTypeDataFactory "instance" _AudioContentTypeDataFactory_instance)

