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
; package org.allbinary.media.image.comparison
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.media.image.capture.CapturedImageWorkerResultsListener [CapturedImageWorkerResultsListener])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] ImageComparisonWorker [#* (java_bases BasicEventHandler CapturedImageWorkerResultsListener)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "bufferedImageVector" None))
    (. (vars self) (setdefault "imageComparatorConstraintsInterface" None))
    (. (vars self) (setdefault "imageComparator" None))
    (. (vars self) (setdefault "running" False))
    (. (vars self) (setdefault "index2" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.bufferedImageVector (BasicArrayListD))
    (when (not-in "imageComparatorConstraintsInterface" (vars self))
      (setv self.imageComparatorConstraintsInterface None))
    (when (not-in "imageComparator" (vars self))
      (setv self.imageComparator None))
    (when (not-in "running" (vars self))
      (setv self.running False))
    (when (not-in "index2" (vars self))
      (setv self.index2 0))
    None)
  (defn __init__ [self #^ ImageComparatorConstraintsInterface imageComparatorConstraintsInterface]
    (__class__._java_defaults self)
    (import org.allbinary.media.image.comparison.ImageComparator [ImageComparator])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.imageComparatorConstraintsInterface imageComparatorConstraintsInterface)
    (setv self.imageComparator (ImageComparator imageComparatorConstraintsInterface))
    None)
  (defn isRunning [self]
    (with [(java_monitor self.lockObject)]
      (return self.running))
    None)
  (defn setRunning [self #^ bool running]
    (with [(java_monitor self.lockObject)]
      (setv self.running running))
    None)
  (defn onCaptureEvent [self #^ CapturedImageWorkerResultsEvent capturedImageWorkerResultsEvent]
    (import org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent [CapturedImageWorkerResultsEvent])
    (with [(java_monitor self.lockObject)]
      (self.bufferedImageVector.add capturedImageWorkerResultsEvent)
      (when (> (self.bufferedImageVector.size) 1)
        (self.run)))
    None)
  (defn onEvent [self #^ AllBinaryEventObject allBinaryEventObject]
    (import org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent [CapturedImageWorkerResultsEvent])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (with [(java_monitor self.lockObject)]
      (self.onCaptureEvent allBinaryEventObject))
    None)
  (defn run [self]
    (import org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable [ImageComparisonResultFrameCacheable])
    (import org.allbinary.media.image.comparison.ImageComparisonResultCacheSingleton [ImageComparisonResultCacheSingleton])
    (import org.allbinary.media.image.comparison.ImageComparisonResultsEvent [ImageComparisonResultsEvent])
    (import org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent [CapturedImageWorkerResultsEvent])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.RUN)
      (self.setRunning True)
      (setv timeHelper (TimeDelayHelper 1000))
      (timeHelper.setStartTimeTNT)
      (when (self.imageComparatorConstraintsInterface.isFrameAllowed self.index2)
        (setv capturedImageWorkerResultsEvent (* [None] 2))
        (setv (get capturedImageWorkerResultsEvent 0) (self.bufferedImageVector.get 0))
        (setv (get capturedImageWorkerResultsEvent 1) (self.bufferedImageVector.get 1))
        (if (and (self.imageComparatorConstraintsInterface.isImageValid (. (get capturedImageWorkerResultsEvent 0) (getBufferedImage))) (self.imageComparatorConstraintsInterface.isImageValid (. (get capturedImageWorkerResultsEvent 1) (getBufferedImage))))
          (do
            (setv imageComparisonResult (self.imageComparator.compare (. (get capturedImageWorkerResultsEvent 0) (getBufferedImage)) (. (get capturedImageWorkerResultsEvent 1) (getBufferedImage)) (. (get capturedImageWorkerResultsEvent 0) (getFrame)) (. (get capturedImageWorkerResultsEvent 1) (getFrame)) 0))
            (setv frame (. (get capturedImageWorkerResultsEvent 1) (getFrame)))
            (setv imageComparisonResultFrameCacheable (ImageComparisonResultFrameCacheable imageComparisonResult frame))
            (. (ImageComparisonResultCacheSingleton.getInstance) (add imageComparisonResultFrameCacheable))
            (self.fireEvent (ImageComparisonResultsEvent self imageComparisonResult))
            (self.logUtil.putF (str (. (StringMaker) (append "Image Comparison Result: ") (append (str imageComparisonResult)) (append " for frame: ") (appendlong frame))) self self.commonStrings.RUN))
          (self.logUtil.putF "An Image Was Not Valid: Image Worker Event Processing terminated" self self.commonStrings.RUN)))
      (self.bufferedImageVector.remove 0)
      (setv self.index2 (if (!= self.index2 2147483647) (+ self.index2 1) (- 2147483648)))
      (setv message (str (. (StringMaker) (append "Frame: ") (appendint self.index2) (append (. (CommonLabels.getInstance) ELAPSED)) (appendlong (int (timeHelper.getElapsedTNT))))))
      (self.logUtil.putF message self self.commonStrings.RUN)
      (self.setRunning False)
      (self.logUtil.putF self.commonStrings.END self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent import CapturedImageWorkerResultsEvent
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

