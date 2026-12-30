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
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.audio.CompositeSound [CompositeSound])
;Use 8hz16bitmono for most J2ME
(defclass [java_inherited_overloads] GameYouWinSound [CompositeSound]
  (setv #^ Sound soundInterface None)
  (defn __init__ [self]
    (. (super) (__init__ "resource:/wav/youwin.wav"))
    None)
  (defn [staticmethod] getInstance []
    (return GameYouWinSound.soundInterface)))

(defn _GameYouWinSound_soundInterface []
  (return (GameYouWinSound)))

(lazy_static GameYouWinSound "soundInterface" _GameYouWinSound_soundInterface)

