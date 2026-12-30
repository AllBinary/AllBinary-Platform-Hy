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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import org.allbinary.thread.RunnableInterface [RunnableInterface])
(defclass AbstractInputAutomationWorker [RunnableInterface]
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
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
  (defn __init__ [self #^ InputAutomationActionInterface inputAutomationActionInterface]
    (__class__._init_fields self)
    None)
  (defn setThread [self #^ JavaThread thread]
    None)
  (defn isRunning [self]
    (with [(java_monitor self.lockObject)]
      (return self.running))
    None)
  (defn setRunning [self #^ bool running]
    (with [(java_monitor self.lockObject)]
      (setv self.running running))
    None)
  (defn isAnyDataWorkerRunning [self]
    (with [(java_monitor self.lockObject)]
      (when (and (is-not self.captureThread None) (or (self.captureThread.is_alive) (java_predicate (self.getCaptureWorker) "isRunning") (java_predicate (self.getMotionRectanglesWorker) "isRunning") (java_predicate (self.getImageComparisonWorker) "isRunning")))
        (return True))
      (return False))
    None)
  (defn startDataWorkers [self]
    (with [(java_monitor self.lockObject)]
      (when (not (self.isAnyDataWorkerRunning))
        (setv self.captureThread (JavaThread :target (. (self.getCaptureWorker) run)))
        (self.logUtil.putF (+ "Starting CaptureWorkers - Need more images - Thread State: " (if (is-not (setx _js (str (self.captureThread.getState))) None) _js "null")) self "startCaptureWorkers")
        (self.captureThread.start)))
    None)
  (defn waitForDataWorkers [self]
    (with [(java_monitor self.lockObject)]
      (while (self.isAnyDataWorkerRunning)
        (self.logUtil.putF "Waiting" self self.commonStrings.RUN)
        (time.sleep (/ 250 1000))))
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
        (setv self.index (if (!= self.index 9223372036854775807) (+ self.index 1) (- 9223372036854775808)))
        (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) ELAPSED)) None) _js "null") (java_str (timeHelper.getElapsedTNT)) " Index: " (str self.index)) self self.commonStrings.RUN))
      (self.stopDataWorkers)
      (self.waitForDataWorkers)
      (self.logUtil.putF self.commonStrings.END self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None)
  (defn getInputAutomationActionInterface [self]
    (return self.inputAutomationActionInterface))
  (defn setInputAutomationActionInterface [self #^ InputAutomationActionInterface inputAutomationActionInterface]
    (setv self.inputAutomationActionInterface inputAutomationActionInterface)
    None)
  (defn getCaptureWorker [self]
    (import org.allbinary.input.media.image.capture.CaptureWorkerInterface [CaptureWorkerInterface])
    (return self.captureWorkerInterface))
  (defn setCaptureWorker [self #^ CaptureWorkerInterface captureWorkerInterface]
    (import org.allbinary.input.media.image.capture.CaptureWorkerInterface [CaptureWorkerInterface])
    (setv self.captureWorkerInterface captureWorkerInterface)
    None)
  (defn getImageComparisonWorker [self]
    (import org.allbinary.media.image.comparison.ImageComparisonWorker [ImageComparisonWorker])
    (return self.imageComparisonWorker))
  (defn setImageComparisonWorker [self #^ ImageComparisonWorker imageComparisonWorker]
    (import org.allbinary.media.image.comparison.ImageComparisonWorker [ImageComparisonWorker])
    (setv self.imageComparisonWorker imageComparisonWorker)
    None)
  (defn getMotionRectanglesWorker [self]
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesWorker [MotionRectanglesWorker])
    (return self.motionRectanglesWorker))
  (defn setMotionRectanglesWorker [self #^ MotionRectanglesWorker motionRectanglesWorker]
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesWorker [MotionRectanglesWorker])
    (setv self.motionRectanglesWorker motionRectanglesWorker)
    None))

; from org.allbinary.input.media.image.capture.CaptureWorkerInterface import CaptureWorkerInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.image.comparison.ImageComparisonWorker import ImageComparisonWorker
; from org.allbinary.media.image.comparison.motion.MotionRectanglesWorker import MotionRectanglesWorker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

