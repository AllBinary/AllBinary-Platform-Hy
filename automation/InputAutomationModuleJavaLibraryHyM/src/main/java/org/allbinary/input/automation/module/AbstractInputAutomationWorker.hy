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
; package org.allbinary.input.automation.module
(import __future__ [annotations])
(import time)
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import org.allbinary.thread.RunnableInterface [RunnableInterface])
(defclass AbstractInputAutomationWorker [RunnableInterface]
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "index" (vars self))
      (setv self.index 0))
    (when (not-in "running" (vars self))
      (setv self.running False))
    (when (not-in "inputAutomationActionInterface" (vars self))
      (setv self.inputAutomationActionInterface None))
    (when (not-in "captureWorkerInterface" (vars self))
      (setv self.captureWorkerInterface None))
    (when (not-in "imageComparisonWorker" (vars self))
      (setv self.imageComparisonWorker None))
    (when (not-in "motionRectanglesWorker" (vars self))
      (setv self.motionRectanglesWorker None))
    (when (not-in "captureThread" (vars self))
      (setv self.captureThread None))
    None)
  (defn __init__ [self inputAutomationActionInterface]
    (__class__._init_fields self)
    None)
  (defn setThread [self thread]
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
  (defn isAnyDataWorkerRunning [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_isAnyDataWorkerRunning_unlocked") (__get__ self __class__)))))
    None)
  (defn _isAnyDataWorkerRunning_unlocked [self]
    (when (and (is-not self.captureThread None) (or (self.captureThread.is_alive) (java_predicate (self.getCaptureWorker) "isRunning") (java_predicate (self.getMotionRectanglesWorker) "isRunning") (java_predicate (self.getImageComparisonWorker) "isRunning")))
      (return True))
    (return False))
  (defn startDataWorkers [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_startDataWorkers_unlocked") (__get__ self __class__)))))
    None)
  (defn _startDataWorkers_unlocked [self]
    (when (not (self.isAnyDataWorkerRunning))
      (setv self.captureThread (JavaThread :target (. (self.getCaptureWorker) run)))
      (self.logUtil.putF (+ "Starting CaptureWorkers - Need more images - Thread State: " (str (self.captureThread.getState))) self "startCaptureWorkers")
      (self.captureThread.start))
    None)
  (defn waitForDataWorkers [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_waitForDataWorkers_unlocked") (__get__ self __class__)))))
    None)
  (defn _waitForDataWorkers_unlocked [self]
    (while (self.isAnyDataWorkerRunning)
      (self.logUtil.putF "Waiting" self self.commonStrings.RUN)
      (time.sleep (/ 250 1000)))
    None)
  (defn stopDataWorkers [self]
    (. (self.getCaptureWorker) (setRunning False))
    None)
  (defn process [self]
    (raise (RuntimeError)))
  (defn run [self]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.RUN)
      (self.setRunning True)
      (setv timeHelper (TimeDelayHelper 1000))
      (while (java_predicate self "isRunning")
        (timeHelper.setStartTimeTNT)
        (self.process)
        (+= self.index 1)
        (self.logUtil.putF (+ (str (+ (. (CommonLabels.getInstance) ELAPSED) (timeHelper.getElapsedTNT))) " Index: " (str self.index)) self self.commonStrings.RUN))
      (self.stopDataWorkers)
      (self.waitForDataWorkers)
      (self.logUtil.putF self.commonStrings.END self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None)
  (defn getInputAutomationActionInterface [self]
    (return self.inputAutomationActionInterface))
  (defn setInputAutomationActionInterface [self inputAutomationActionInterface]
    (setv self.inputAutomationActionInterface inputAutomationActionInterface)
    None)
  (defn getCaptureWorker [self]
    (import org.allbinary.input.media.image.capture.CaptureWorkerInterface [CaptureWorkerInterface])
    (return self.captureWorkerInterface))
  (defn setCaptureWorker [self captureWorkerInterface]
    (import org.allbinary.input.media.image.capture.CaptureWorkerInterface [CaptureWorkerInterface])
    (setv self.captureWorkerInterface captureWorkerInterface)
    None)
  (defn getImageComparisonWorker [self]
    (import org.allbinary.media.image.comparison.ImageComparisonWorker [ImageComparisonWorker])
    (return self.imageComparisonWorker))
  (defn setImageComparisonWorker [self imageComparisonWorker]
    (import org.allbinary.media.image.comparison.ImageComparisonWorker [ImageComparisonWorker])
    (setv self.imageComparisonWorker imageComparisonWorker)
    None)
  (defn getMotionRectanglesWorker [self]
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesWorker [MotionRectanglesWorker])
    (return self.motionRectanglesWorker))
  (defn setMotionRectanglesWorker [self motionRectanglesWorker]
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesWorker [MotionRectanglesWorker])
    (setv self.motionRectanglesWorker motionRectanglesWorker)
    None))

; from org.allbinary.input.media.image.capture.CaptureWorkerInterface import CaptureWorkerInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.image.comparison.ImageComparisonWorker import ImageComparisonWorker
; from org.allbinary.media.image.comparison.motion.MotionRectanglesWorker import MotionRectanglesWorker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

