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
; package org.allbinary.media.graphics.geography.map.racetrack
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FinalPositionRaceTrackFactory []
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ int FIRST_POSITION 1)
  (setv #^ int index None)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (with [(java_monitor FinalPositionRaceTrackFactory.CLASS_LOCK_OBJECT)]
      (return (or (setattr FinalPositionRaceTrackFactory "index" (if (< (setx _jo0 FinalPositionRaceTrackFactory.index) 1073741823) (+ _jo0 1) (if (!= _jo0 2147483647) (+ _jo0 1) (- 2147483648)))) _jo0)))
    None)
  (defn [staticmethod] reset []
    (with [(java_monitor FinalPositionRaceTrackFactory.CLASS_LOCK_OBJECT)]
      (setv FinalPositionRaceTrackFactory.index FinalPositionRaceTrackFactory.FIRST_POSITION))
    None))

; from org.allbinary.thread.SynchObject import SynchObject
(defn _FinalPositionRaceTrackFactory_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static FinalPositionRaceTrackFactory "CLASS_LOCK_OBJECT" _FinalPositionRaceTrackFactory_CLASS_LOCK_OBJECT)
(defn _FinalPositionRaceTrackFactory_index []
  (return FinalPositionRaceTrackFactory.FIRST_POSITION))

(lazy_static FinalPositionRaceTrackFactory "index" _FinalPositionRaceTrackFactory_index)

