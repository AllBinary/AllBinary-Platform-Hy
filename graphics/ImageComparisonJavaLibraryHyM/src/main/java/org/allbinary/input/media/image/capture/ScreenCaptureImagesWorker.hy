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
; package org.allbinary.input.media.image.capture
(import __future__ [annotations])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(import org.allbinary.input.media.image.capture.CaptureWorkerInterface [CaptureWorkerInterface])
(defclass [java_inherited_overloads] ScreenCaptureImagesWorker [#* (java_bases BasicEventHandler CaptureWorkerInterface)]
  (setv #^ int index 0)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "running" False))
    (. (vars self) (setdefault "screenScavangerRobot" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "running" (vars self))
      (setv self.running False))
    (when (not-in "screenScavangerRobot" (vars self))
      (setv self.screenScavangerRobot None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.media.image.capture.ScreenScavangerRobot [ScreenScavangerRobot])
    (import org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory [ProcessingFrameIndexFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.screenScavangerRobot (ScreenScavangerRobot))
    (setv ScreenCaptureImagesWorker.index (ProcessingFrameIndexFactory.next))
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
  (defn setThread [self thread]
    None)
  (defn run [self]
    (import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton [CapturedBufferedImagesCacheSingleton])
    (import org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent [CapturedImageWorkerResultsEvent])
    (import org.allbinary.media.image.cache.BufferedImageFrameCacheable [BufferedImageFrameCacheable])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.RUN)
      (self.setRunning True)
      (setv timeHelper (TimeDelayHelper 1000))
      (while (self.isRunning)
        (timeHelper.setStartTimeTNT)
        (setv bufferedImage (get (self.screenScavangerRobot.getScreenAsBufferedImages) 0))
        (setv frame (int ScreenCaptureImagesWorker.index))
        (+= ScreenCaptureImagesWorker.index 1)
        (. (CapturedBufferedImagesCacheSingleton.getInstance) (add (BufferedImageFrameCacheable bufferedImage frame)))
        (setv capturedImageEvent (CapturedImageWorkerResultsEvent self frame bufferedImage))
        (self.fireEvent capturedImageEvent)
        (self.logUtil.putF (+ (. (CommonLabels.getInstance) ELAPSED) (timeHelper.getElapsedTNT)) self self.commonStrings.RUN)
        (self.setRunning False))
      (self.logUtil.putF self.commonStrings.END self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None))

; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.image.cache.BufferedImageFrameCacheable import BufferedImageFrameCacheable
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

