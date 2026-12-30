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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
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
    (with [(java_monitor self.lockObject)]
      (return self.running))
    None)
  (defn setRunning [self #^ bool running]
    (with [(java_monitor self.lockObject)]
      (setv self.running running))
    None)
  (defn setThread [self #^ JavaThread thread]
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
        (setv ScreenCaptureImagesWorker.index (if (!= ScreenCaptureImagesWorker.index 9223372036854775807) (+ ScreenCaptureImagesWorker.index 1) (- 9223372036854775808)))
        (. (CapturedBufferedImagesCacheSingleton.getInstance) (add (BufferedImageFrameCacheable bufferedImage frame)))
        (setv capturedImageEvent (CapturedImageWorkerResultsEvent self frame bufferedImage))
        (self.fireEvent capturedImageEvent)
        (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) ELAPSED)) None) _js "null") (java_str (timeHelper.getElapsedTNT))) self self.commonStrings.RUN)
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

