; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.media.audio.music
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass MusicManagerFactory []
  (defn [staticmethod] createMusicManager [#^ BasicArrayList soundList]
    (import org.allbinary.media.audio.music.MusicManager [MusicManager])
    (import org.allbinary.media.audio.music.MusicService [MusicService])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (MusicManager MusicService soundList))))

; from org.allbinary.util.BasicArrayList import BasicArrayList

