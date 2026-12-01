; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
;  
; By agreeing to this license you and any business entity you represent are 
; legally bound to the AllBinary Open License Version 1 legal agreement. 
;  
; You may obtain the AllBinary Open License Version 1 legal agreement from 
; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;  
; Created By: Travis Berthelot  
; Generated Code Do Not Modify
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.audio.CompositeSound [CompositeSound])
(defclass [java_inherited_overloads] SelectBuildingSound [CompositeSound]
  (setv #^ Sound soundInterface None)
  (defn __init__ [self]
    (. (super) (__init__ "resource:/wav/select_building.wav"))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.media.audio.Sound [Sound])
    (return SelectBuildingSound.soundInterface)))

; from org.allbinary.media.audio.Sound import Sound
(defn _SelectBuildingSound_soundInterface []
  (import org.allbinary.media.audio.Sound [Sound])
  (return (SelectBuildingSound)))

(lazy_static SelectBuildingSound "soundInterface" _SelectBuildingSound_soundInterface)

