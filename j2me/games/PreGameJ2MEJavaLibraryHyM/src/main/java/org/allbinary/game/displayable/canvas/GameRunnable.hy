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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(defclass GameRunnable [object]
  (defn _init_fields [self]
    (setv self.WAIT 240)
    (setv self.FAST 60)
    (setv self.waitInMillis self.WAIT)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn run [self]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (. (DisplayInfoSingleton.getInstance) (process))
    None)
  (defn processLoopSleep [self]
    (time.sleep (/ self.waitInMillis 1000))
    None))

; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton

