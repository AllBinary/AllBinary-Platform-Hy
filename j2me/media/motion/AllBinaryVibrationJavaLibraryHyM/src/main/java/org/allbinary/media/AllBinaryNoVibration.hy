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
; package org.allbinary.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.AllBinaryVibrationME [AllBinaryVibrationME])
(defclass [java_inherited_overloads] AllBinaryNoVibration [AllBinaryVibrationME]
  (setv #^ AllBinaryVibrationME NO_VIBRATION None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn vibrate [self duration type_ volume]
    None))

(defn _AllBinaryNoVibration_NO_VIBRATION []
  (return (AllBinaryNoVibration)))

(lazy_static AllBinaryNoVibration "NO_VIBRATION" _AllBinaryNoVibration_NO_VIBRATION)

