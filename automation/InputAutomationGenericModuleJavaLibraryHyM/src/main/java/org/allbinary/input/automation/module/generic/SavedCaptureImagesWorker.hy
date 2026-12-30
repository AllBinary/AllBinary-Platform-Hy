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
; package org.allbinary.input.automation.module.generic
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.media.image.capture.CaptureWorkerInterface [CaptureWorkerInterface])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] SavedCaptureImagesWorker [#* (java_bases BasicEventHandler CaptureWorkerInterface)]
  (setv #^ int index 0)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "running" False))
    (. (vars self) (setdefault "screenScavangerRobot" None))
    (. (vars self) (setdefault "savedCaptureGenericProfileDataWorkerType" None))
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
    (when (not-in "savedCaptureGenericProfileDataWorkerType" (vars self))
      (setv self.savedCaptureGenericProfileDataWorkerType None))
    None)
  (defn __init__ [self #^ SavedCaptureGenericProfileDataWorkerType savedCaptureGenericProfileDataWorkerType]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType [SavedCaptureGenericProfileDataWorkerType])
    (import org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory [ProcessingFrameIndexFactory])
    (import org.allbinary.input.media.image.capture.ScreenScavangerRobot [ScreenScavangerRobot])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.savedCaptureGenericProfileDataWorkerType savedCaptureGenericProfileDataWorkerType)
    (setv self.screenScavangerRobot (ScreenScavangerRobot))
    (setv SavedCaptureImagesWorker.index (ProcessingFrameIndexFactory.next))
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
  (defn run [self]
    (import java.io.File [File])
    (import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton [CapturedBufferedImagesCacheSingleton])
    (import org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent [CapturedImageWorkerResultsEvent])
    (import org.allbinary.logic.java.number.LongUtil [LongUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.media.MediaDataFactory [MediaDataFactory])
    (import org.allbinary.media.image.cache.BufferedImageFrameCacheable [BufferedImageFrameCacheable])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.RUN)
      (self.setRunning True)
      (setv timeHelper (TimeDelayHelper 1000))
      (while (java_predicate self "isRunning")
        (timeHelper.setStartTimeTNT)
        (setv frame (int SavedCaptureImagesWorker.index))
        (setv filePathStringBuffer (StringMaker))
        (filePathStringBuffer.append (self.savedCaptureGenericProfileDataWorkerType.getPath))
        (filePathStringBuffer.append (LongUtil.fillIn (str frame)))
        (filePathStringBuffer.append (. (MediaDataFactory.getInstance) JPG (getExtension)))
        (setv filePath (str filePathStringBuffer))
        (self.logUtil.putF (+ "Loading Image File Path: " (if (is-not filePath None) filePath "null")) self self.commonStrings.RUN)
        (setv file (File filePath))
        (if (java_predicate file "isFile")
          (do
            (setv bufferedImage (ImageIO.read file))
            (setv SavedCaptureImagesWorker.index (if (!= SavedCaptureImagesWorker.index 9223372036854775807) (+ SavedCaptureImagesWorker.index 1) (- 9223372036854775808)))
            (. (CapturedBufferedImagesCacheSingleton.getInstance) (add (BufferedImageFrameCacheable bufferedImage frame)))
            (setv capturedImageEvent (CapturedImageWorkerResultsEvent self frame bufferedImage))
            (self.fireEvent capturedImageEvent))
          (self.logUtil.putF (+ "Could Not Load File: " (if (is-not filePath None) filePath "null")) self self.commonStrings.RUN))
        (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) ELAPSED)) None) _js "null") (java_str (timeHelper.getElapsedTNT))) self self.commonStrings.RUN)
        (self.setRunning False))
      (self.logUtil.putF self.commonStrings.END self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None))

; from java.awt.image.BufferedImage import BufferedImage
; from java.io.File import File
; from javax.imageio.ImageIO import ImageIO
; from org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType import SavedCaptureGenericProfileDataWorkerType
; from org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton import CapturedBufferedImagesCacheSingleton
; from org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent import CapturedImageWorkerResultsEvent
; from org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory import ProcessingFrameIndexFactory
; from org.allbinary.input.media.image.capture.ScreenScavangerRobot import ScreenScavangerRobot
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.number.LongUtil import LongUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.media.MediaDataFactory import MediaDataFactory
; from org.allbinary.media.image.cache.BufferedImageFrameCacheable import BufferedImageFrameCacheable
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

