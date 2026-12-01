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
; package org.allbinary.media.image.search
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(import org.allbinary.media.image.comparison.ImageComparisonResultsListener [ImageComparisonResultsListener])
(defclass [java_inherited_overloads] ImageComparisonSearchWorker [#* (java_bases BasicEventHandler ImageComparisonResultsListener)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "imageComparisonInfoVector" None))
    (. (vars self) (setdefault "index" 0))
    (. (vars self) (setdefault "running" False))
    (. (vars self) (setdefault "imageSearchConstraintsInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "imageComparisonInfoVector" (vars self))
      (setv self.imageComparisonInfoVector None))
    (when (not-in "index" (vars self))
      (setv self.index 0))
    (when (not-in "running" (vars self))
      (setv self.running False))
    (when (not-in "imageSearchConstraintsInterface" (vars self))
      (setv self.imageSearchConstraintsInterface None))
    None)
  (defn __init__ [self imageSearchConstraintsInterface]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.imageComparisonInfoVector (BasicArrayListD))
    (setv self.imageSearchConstraintsInterface imageSearchConstraintsInterface)
    None)
  (defn onImageComparisonResultsEvent [self imageComparisonResultsEvent]
    (import org.allbinary.media.image.comparison.ImageComparisonResultsEvent [ImageComparisonResultsEvent])
    (self.imageComparisonInfoVector.add (imageComparisonResultsEvent.getImageComparisonResult))
    (self.run)
    None)
  (defn onEvent [self allBinaryEventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.media.image.comparison.ImageComparisonResultsEvent [ImageComparisonResultsEvent])
    (self.onImageComparisonResultsEvent allBinaryEventObject)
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
    (import org.allbinary.media.image.comparison.ImageComparisonResult [ImageComparisonResult])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.RUN)
      (self.setRunning True)
      (setv timeHelper (TimeDelayHelper 1000))
      (timeHelper.setStartTimeTNT)
      (setv imageComparisonInfo (self.imageComparisonInfoVector.get 0))
      (self.logUtil.putF (str imageComparisonInfo) self self.commonStrings.RUN)
      (setv latestBufferedImage (get (imageComparisonInfo.getBufferedImages) 1))
      (self.imageComparisonInfoVector.remove imageComparisonInfo)
      (+= self.index 1)
      (self.logUtil.putF (+ (. (CommonLabels.getInstance) ELAPSED) (timeHelper.getElapsedTNT)) self self.commonStrings.RUN)
      (self.setRunning False)
      (self.logUtil.putF self.commonStrings.END self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None))

; from java.awt.image.BufferedImage import BufferedImage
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

