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
; package org.allbinary.media.image.comparison.motion
(import __future__ [annotations])
(import threading)
(import org.allbinary.media.image.comparison.motion.MotionRectanglesResultsListener [MotionRectanglesResultsListener])
(defclass SaveMotionRectanglesResultsWorker [MotionRectanglesResultsListener]
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "running" (vars self))
      (setv self.running False))
    (when (not-in "motionRectanglesVector" (vars self))
      (setv self.motionRectanglesVector None))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.motionRectanglesVector (BasicArrayListD))
    None)
  (defn getMotionRectanglesVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.motionRectanglesVector))
  (defn onMotionRectanglesImageComparisonResultsEvent [self motionRectanglesResultsEvent]
    (. (self.getMotionRectanglesVector) (add motionRectanglesResultsEvent))
    (self.run)
    None)
  (defn onEvent [self allBinaryEventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (self.onMotionRectanglesImageComparisonResultsEvent allBinaryEventObject)
    None)
  (defn isRunning [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_isRunning_unlocked") (__get__ self __class__)))))
    None)
  (defn _isRunning_unlocked [self]
    (return self.running))
  (defn setRunning [self running]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_setRunning_unlocked") (__get__ self __class__)) running)))
    None)
  (defn _setRunning_unlocked [self running]
    (setv self.running running)
    None)
  (defn run [self]
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput [MotionRectanglesImageInputOutput])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.RUN)
      (self.setRunning True)
      (setv timeHelper (TimeDelayHelper 1000))
      (timeHelper.setStartTimeTNT)
      (setv motionRectanglesResultsEvent (. (self.getMotionRectanglesVector) (get 0)))
      (setv motionRectangles (motionRectanglesResultsEvent.getMotionRectangles))
      (. (MotionRectanglesImageInputOutput) (save motionRectangles (motionRectanglesResultsEvent.getFrame)))
      (. (self.getMotionRectanglesVector) (remove motionRectangles))
      (self.logUtil.putF (+ (. (CommonLabels.getInstance) ELAPSED) (timeHelper.getElapsedTNT)) self self.commonStrings.RUN)
      (self.logUtil.putF self.commonStrings.END self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

