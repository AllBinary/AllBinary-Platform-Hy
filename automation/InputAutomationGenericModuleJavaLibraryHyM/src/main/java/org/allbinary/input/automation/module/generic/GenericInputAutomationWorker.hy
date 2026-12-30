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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.input.automation.module.AbstractInputAutomationWorker [AbstractInputAutomationWorker])
(defclass [java_inherited_overloads] GenericInputAutomationWorker [AbstractInputAutomationWorker]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "PROCESS_DATA_WORKER_RESULTS" None))
    (. (vars self) (setdefault "lastFrame" None))
    (. (vars self) (setdefault "frame" None))
    (. (vars self) (setdefault "genericProfile" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.PROCESS_DATA_WORKER_RESULTS "processDataWorkerResults")
    (setv self.lastFrame (int (- 1)))
    (when (not-in "frame" (vars self))
      (setv self.frame None))
    (when (not-in "genericProfile" (vars self))
      (setv self.genericProfile None))
    None)
  (defn __init__ [self #^ InputAutomationActionInterface inputAutomationActionInterface #^ GenericProfile genericProfile #^ MotionRectangleConstraintsInterface motionRectangleConstraintsInterface #^ ImageComparatorConstraintsInterface imageComparatorConstraintsInterface]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory [GenericProfileCaptureWorkerFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.automation.module.InputAutomationActionInterface [InputAutomationActionInterface])
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType [GenericProfileDataWorkerType])
    (import org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface [ImageComparatorConstraintsInterface])
    (import org.allbinary.media.image.comparison.ImageComparisonWorker [ImageComparisonWorker])
    (import org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface [MotionRectangleConstraintsInterface])
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesWorker [MotionRectanglesWorker])
    (. (super) (__init__ inputAutomationActionInterface))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.setCaptureWorker (GenericProfileCaptureWorkerFactory.getInstance genericProfile))
    (self.setInputAutomationActionInterface inputAutomationActionInterface)
    (self.setImageComparisonWorker (ImageComparisonWorker imageComparatorConstraintsInterface))
    (self.setMotionRectanglesWorker (MotionRectanglesWorker motionRectangleConstraintsInterface))
    (self.setGenericProfile genericProfile)
    (setv vector (. (self.getGenericProfile) (getGenericProfileDataWorkerTypeVector)))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv genericProfileDataWorkerType (vector.get index))
      (self.logUtil.putF (+ "Adding Listener: " (java_str genericProfileDataWorkerType)) self self.commonStrings.CONSTRUCTOR)
      (cond
        (is genericProfileDataWorkerType GenericProfileDataWorkerType.COMPARISON)
          (. (self.getCaptureWorker) (addListenerInterface (self.getImageComparisonWorker)))
        (is genericProfileDataWorkerType GenericProfileDataWorkerType.MOTION)
          (. (self.getImageComparisonWorker) (addListenerInterface (self.getMotionRectanglesWorker)))))
    None)
  (defn processDataWorkerResults [self]
    (import org.allbinary.input.automation.module.generic.CaptureWorkerUtil [CaptureWorkerUtil])
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction [GenericProfileAction])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript [GenericProfileActionScript])
    (import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton [CapturedBufferedImagesCacheSingleton])
    (import org.allbinary.logic.util.cache.J2SECacheInterface [J2SECacheInterface])
    (self.logUtil.putF self.commonStrings.START self self.PROCESS_DATA_WORKER_RESULTS)
    (self.waitForDataWorkers)
    (setv cacheInterface (CapturedBufferedImagesCacheSingleton.getInstance))
    (setv keyArray (. (cacheInterface.keySet) (toArray)))
    (if (> (len keyArray) 0)
      (do
        (self.logUtil.putF "Image Available" self self.PROCESS_DATA_WORKER_RESULTS)
        (self.setFrame (get keyArray (- (len keyArray) 1)))
        (when (> (self.getFrame) self.lastFrame)
          (self.logUtil.putF (+ "Processing new frame: " (java_str (self.getFrame))) self self.PROCESS_DATA_WORKER_RESULTS)
          (setv hashMap (. (self.getGenericProfile) (getGenericProfileActions) (getHashMap)))
          (setv set (hashMap.keySet))
          (self.logUtil.putF (+ "Processing " (str (set.size)) "Actions") self self.PROCESS_DATA_WORKER_RESULTS)
          (setv actionNameArray (set.toArray))
          (setv size (len actionNameArray))
          (for [index (range 0 size)]
            (setv actionNameString (get actionNameArray index))
            (self.logUtil.putF (+ "Processing Action: " (if (is-not actionNameString None) actionNameString "null")) self self.PROCESS_DATA_WORKER_RESULTS)
            (setv genericProfileAction (hashMap.get actionNameString))
            (setv genericProfileActionScript (genericProfileAction.getGenericProfileActionScript))
            (setv vector (genericProfileActionScript.getProfileActionConditionInterfaceVector))
            (CaptureWorkerUtil.processProfileActionConditions vector (self.getFrame)))
          (setv self.lastFrame (self.getFrame))))
      (self.logUtil.putF "Image Not Available" self self.PROCESS_DATA_WORKER_RESULTS))
    None)
  (defn process [self]
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.PROCESS)
    (self.startDataWorkers)
    (self.processDataWorkerResults)
    None)
  (defn getGenericProfile [self]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (return self.genericProfile))
  (defn setGenericProfile [self #^ GenericProfile genericProfile]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (setv self.genericProfile genericProfile)
    None)
  (defn getFrame [self]
    (return self.frame))
  (defn setFrame [self #^ int frame]
    (setv self.frame frame)
    None))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.input.automation.module.InputAutomationActionInterface import InputAutomationActionInterface
; from org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile import GenericProfile
; from org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType import GenericProfileDataWorkerType
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction import GenericProfileAction
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript import GenericProfileActionScript
; from org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton import CapturedBufferedImagesCacheSingleton
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.cache.J2SECacheInterface import J2SECacheInterface
; from org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface import ImageComparatorConstraintsInterface
; from org.allbinary.media.image.comparison.ImageComparisonWorker import ImageComparisonWorker
; from org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface import MotionRectangleConstraintsInterface
; from org.allbinary.media.image.comparison.motion.MotionRectanglesWorker import MotionRectanglesWorker

