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
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FinalPositionRaceTrackFactory []
  (setv #^ int FIRST_POSITION 1)
  (setv #^ int index None)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (with [FinalPositionRaceTrackFactory._lock]
      (return (FinalPositionRaceTrackFactory._getInstance_unlocked)))
    None)
  (defn [staticmethod] _getInstance_unlocked []
    (return (- (or (setattr FinalPositionRaceTrackFactory "index" (+ FinalPositionRaceTrackFactory.index 1)) FinalPositionRaceTrackFactory.index) 1)))
  (defn [staticmethod] reset []
    (with [FinalPositionRaceTrackFactory._lock]
      (return (FinalPositionRaceTrackFactory._reset_unlocked)))
    None)
  (defn [staticmethod] _reset_unlocked []
    (setv FinalPositionRaceTrackFactory.index FinalPositionRaceTrackFactory.FIRST_POSITION)
    None))

(defn _FinalPositionRaceTrackFactory_index []
  (return FinalPositionRaceTrackFactory.FIRST_POSITION))

(lazy_static FinalPositionRaceTrackFactory "index" _FinalPositionRaceTrackFactory_index)

