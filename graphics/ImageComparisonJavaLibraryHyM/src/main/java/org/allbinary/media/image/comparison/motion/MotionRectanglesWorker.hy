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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(import org.allbinary.media.image.comparison.ImageComparisonResultsListener [ImageComparisonResultsListener])
(defclass [java_inherited_overloads] MotionRectanglesWorker [#* (java_bases BasicEventHandler ImageComparisonResultsListener)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "imageComparisonInfoVector" None))
    (. (vars self) (setdefault "motionRectangleConstraintsInterface" None))
    (. (vars self) (setdefault "index" 0))
    (. (vars self) (setdefault "running" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.imageComparisonInfoVector (BasicArrayListD))
    (when (not-in "motionRectangleConstraintsInterface" (vars self))
      (setv self.motionRectangleConstraintsInterface None))
    (when (not-in "index" (vars self))
      (setv self.index 0))
    (when (not-in "running" (vars self))
      (setv self.running False))
    None)
  (defn __init__ [self #^ MotionRectangleConstraintsInterface motionRectangleConstraintsInterface]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.motionRectangleConstraintsInterface motionRectangleConstraintsInterface)
    None)
  (defn onImageComparisonResultsEvent [self #^ ImageComparisonResultsEvent imageComparisonResultsEvent]
    (import org.allbinary.media.image.comparison.ImageComparisonResultsEvent [ImageComparisonResultsEvent])
    (self.imageComparisonInfoVector.add imageComparisonResultsEvent)
    (self.run)
    None)
  (defn onEvent [self #^ AllBinaryEventObject allBinaryEventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.media.image.comparison.ImageComparisonResultsEvent [ImageComparisonResultsEvent])
    (self.onImageComparisonResultsEvent allBinaryEventObject)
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
    (import org.allbinary.media.image.comparison.motion.AllMotionRectangles [AllMotionRectangles])
    (import org.allbinary.media.image.comparison.motion.AllMotionRectanglesResultsCacheSingleton [AllMotionRectanglesResultsCacheSingleton])
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable [MotionRectanglesResultsFrameCacheable])
    (import org.allbinary.media.image.comparison.motion.ConsolidateMotionRectangles [ConsolidateMotionRectangles])
    (import org.allbinary.media.image.comparison.motion.ConsolidatedMotionRectanglesResultsCacheSingleton [ConsolidatedMotionRectanglesResultsCacheSingleton])
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable [MotionRectanglesResultsFrameCacheable])
    (import org.allbinary.media.image.comparison.motion.ConstrainedMotionRectangles [ConstrainedMotionRectangles])
    (import org.allbinary.media.image.comparison.motion.ConstrainedMotionRectanglesResultsCacheSingleton [ConstrainedMotionRectanglesResultsCacheSingleton])
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable [MotionRectanglesResultsFrameCacheable])
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesResultsEvent [MotionRectanglesResultsEvent])
    (import org.allbinary.media.image.comparison.ImageComparisonResult [ImageComparisonResult])
    (import org.allbinary.media.image.comparison.ImageComparisonResultsEvent [ImageComparisonResultsEvent])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.RUN)
      (self.setRunning True)
      (setv timeHelper (TimeDelayHelper 1000))
      (timeHelper.setStartTimeTNT)
      (setv imageComparisonResultsEvent (self.imageComparisonInfoVector.get 0))
      (setv imageComparisonInfo (imageComparisonResultsEvent.getImageComparisonResult))
      (self.logUtil.putF (str imageComparisonInfo) self self.commonStrings.RUN)
      (setv allMotionRectangles (AllMotionRectangles imageComparisonInfo))
      (. (AllMotionRectanglesResultsCacheSingleton.getInstance) (add (MotionRectanglesResultsFrameCacheable allMotionRectangles (imageComparisonInfo.getFrameTwo))))
      (setv consolidatedMotionRectangles (ConsolidateMotionRectangles allMotionRectangles))
      (. (ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance) (add (MotionRectanglesResultsFrameCacheable consolidatedMotionRectangles (imageComparisonInfo.getFrameTwo))))
      (setv constrainedMotionRectangles (ConstrainedMotionRectangles self.motionRectangleConstraintsInterface consolidatedMotionRectangles))
      (constrainedMotionRectangles.applyMotionRectangleConstraints consolidatedMotionRectangles)
      (. (ConstrainedMotionRectanglesResultsCacheSingleton.getInstance) (add (MotionRectanglesResultsFrameCacheable constrainedMotionRectangles (imageComparisonInfo.getFrameTwo))))
      (self.fireEvent (MotionRectanglesResultsEvent self (imageComparisonInfo.getFrameTwo) constrainedMotionRectangles))
      (self.imageComparisonInfoVector.remove imageComparisonResultsEvent)
      (setv self.index (if (!= self.index 9223372036854775807) (+ self.index 1) (- 9223372036854775808)))
      (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) ELAPSED)) None) _js "null") (java_str (timeHelper.getElapsedTNT))) self self.commonStrings.RUN)
      (self.setRunning False)
      (self.logUtil.putF self.commonStrings.END self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.media.image.comparison.ImageComparisonResult import ImageComparisonResult
; from org.allbinary.media.image.comparison.ImageComparisonResultsEvent import ImageComparisonResultsEvent
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

