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
; package org.allbinary.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.IntermissionInterface [IntermissionInterface])
(defclass Intermission [IntermissionInterface]
  (defn _init_fields [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (when (not-in "enabled" (vars self))
      (setv self.enabled False))
    (setv self.timeElapsedHelper (TimeDelayHelper 0))
    (setv self.intermissionEnableListener (NullIntermissionEnableListener.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setListener [self #^ IntermissionEnableListenerInterface enableListener]
    (setv self.intermissionEnableListener enableListener)
    None)
  (defn getTimeDelayHelper [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (return self.timeElapsedHelper))
  (defn setEnabled [self #^ bool enabled]
    (setv self.enabled enabled)
    (when (java_predicate self "isEnabled")
      (. (self.getTimeDelayHelper) (setStartTimeTNT)))
    (self.intermissionEnableListener.notifyIntermission enabled)
    None)
  (defn isEnabled [self]
    (return self.enabled)))

; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
(import org.allbinary.game.NullIntermissionEnableListener [NullIntermissionEnableListener])

