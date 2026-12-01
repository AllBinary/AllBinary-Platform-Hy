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
; package org.allbinary.time
(import __future__ [annotations])
(import time)
(defclass TimeDelayHelper []
  (defn _init_fields [self]
    (setv self.startTime (- 1))
    (setv self.elapsedTimeAtPause (- 9223372036854775808))
    (when (not-in "delay" (vars self))
      (setv self.delay 0))
    None)
  (defn __init__ [self delay]
    (__class__._init_fields self)
    (setv self.delay delay)
    (self.setStartTimeTNT)
    None)
  (defn isTimeTNT [self]
    (setv currentTime (int (* (time.time) 1000)))
    (when (> (- currentTime self.startTime) self.delay)
      (setv self.startTime currentTime)
      (return True))
    (return False))
  (defn isTimeSinceTNT [self delay]
    (setv currentTime (int (* (time.time) 1000)))
    (when (> (- currentTime self.startTime) delay)
      (setv self.startTime currentTime)
      (return True))
    (return False))
  (defn isTime [self currentTime]
    (when (> (- currentTime self.startTime) self.delay)
      (setv self.startTime currentTime)
      (return True))
    (return False))
  (defn isTimeWithoutReset [self currentTime]
    (when (> (- currentTime self.startTime) self.delay)
      (return True))
    (return False))
  (defn isTimeSince [self delay currentTime]
    (when (> (- currentTime self.startTime) self.delay)
      (setv self.startTime currentTime)
      (return True))
    (return False))
  (defn getElapsedTNT [self]
    (return (- (int (* (time.time) 1000)) self.startTime)))
  (defn getElapsed [self currentTime]
    (return (- currentTime self.startTime)))
  (defn isElapsed [self currentTime time]
    (if (> (self.getElapsed currentTime) time)
      (return True)
      (return False))
    None)
  (defn isElapsedTNT [self time]
    (if (> (self.getElapsedTNT) time)
      (return True)
      (return False))
    None)
  (defn setStartTime [self startTime]
    (setv self.startTime startTime)
    None)
  (defn getStartTime [self]
    (return self.startTime))
  (defn setStartTimeTNT [self]
    (setv self.startTime (int (* (time.time) 1000)))
    None)
  (defn pause [self]
    (setv self.elapsedTimeAtPause (self.getElapsedTNT))
    (setv self.startTime 9223372036854775807)
    None)
  (defn resume [self]
    (when (!= self.elapsedTimeAtPause (- 9223372036854775808))
      (setv self.startTime (+ (int (* (time.time) 1000)) self.elapsedTimeAtPause))
      (setv self.elapsedTimeAtPause (- 9223372036854775808))
      (self.setStartTimeTNT)
      (return True))
    (return False))
  (defn toStringAt [self currentTime]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv elapsed (self.getElapsed currentTime))
    (if (> elapsed 0)
      (do
        (setv commonLabels (CommonLabels.getInstance))
        (setv elapsedAsString (str elapsed))
        (return (str (. (StringMaker) (append commonLabels.START) (appendlong self.startTime) (append commonLabels.CURRENT) (appendlong currentTime) (append commonLabels.ELAPSED) (append elapsedAsString)))))
      (return (. (StringUtil.getInstance) EMPTY_STRING)))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv currentTime (int (* (time.time) 1000)))
    (setv elapsed (self.getElapsed currentTime))
    (if (> elapsed 0)
      (do
        (setv commonLabels (CommonLabels.getInstance))
        (setv elapsedAsString (str elapsed))
        (return (str (. (StringMaker) (append commonLabels.START) (appendlong self.startTime) (append commonLabels.CURRENT) (appendlong currentTime) (append commonLabels.ELAPSED) (append elapsedAsString)))))
      (return (. (StringUtil.getInstance) EMPTY_STRING)))
    None)
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels

