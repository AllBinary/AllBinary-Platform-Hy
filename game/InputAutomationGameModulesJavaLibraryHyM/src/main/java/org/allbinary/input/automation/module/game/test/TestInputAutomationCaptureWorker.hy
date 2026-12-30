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
; package org.allbinary.input.automation.module.game.test
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.input.automation.module.AbstractInputAutomationWorker [AbstractInputAutomationWorker])
(defclass [java_inherited_overloads] TestInputAutomationCaptureWorker [AbstractInputAutomationWorker]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "genericProfileActions" None))
    (. (vars self) (setdefault "MESSAGE" None))
    (. (vars self) (setdefault "PROCESS_DATA_WORKER_RESULTS" None))
    (. (vars self) (setdefault "IMAGE_AVAILABLE_SO_PROCESSING" None))
    (. (vars self) (setdefault "IMAGE_NOT_AVAILABLE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "genericProfileActions" (vars self))
      (setv self.genericProfileActions None))
    (setv self.MESSAGE "GenericInputAutomationCaptureWorker")
    (setv self.PROCESS_DATA_WORKER_RESULTS "processDataWorkerResults")
    (setv self.IMAGE_AVAILABLE_SO_PROCESSING "Image Available so processing")
    (setv self.IMAGE_NOT_AVAILABLE "Image Not Available")
    None)
  (defn __init__ [self #^ InputAutomationActionInterface inputAutomationActionInterface #^ GenericProfileActions genericProfileActions #^ ImageComparatorConstraintsInterface imageComparatorConstraintsInterface #^ MotionRectangleConstraintsInterface motionRectangleConstraintsInterface]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.module.InputAutomationActionInterface [InputAutomationActionInterface])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions [GenericProfileActions])
    (import org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface [ImageComparatorConstraintsInterface])
    (import org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface [MotionRectangleConstraintsInterface])
    (. (super) (__init__ inputAutomationActionInterface))
    (__class__._init_fields self)
    (self.logUtil.putF self.MESSAGE self self.commonStrings.CONSTRUCTOR)
    (self.setGenericProfileActions genericProfileActions)
    None)
  (defn processDataWorkerResults [self]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction [GenericProfileAction])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript [GenericProfileActionScript])
    (import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton [CapturedBufferedImagesCacheSingleton])
    (import org.allbinary.logic.util.cache.J2SECacheInterface [J2SECacheInterface])
    (setv cacheInterface (CapturedBufferedImagesCacheSingleton.getInstance))
    (if (> (. (cacheInterface.keySet) (size)) 0)
      (do
        (self.logUtil.putF self.IMAGE_AVAILABLE_SO_PROCESSING self self.PROCESS_DATA_WORKER_RESULTS)
        (setv anyType (get (. (cacheInterface.keySet) (toArray)) 0))
        (setv hashMap (. (self.getGenericProfileActions) (getHashMap)))
        (setv set (hashMap.keySet))
        (setv actionNameArray (set.toArray))
        (setv size (len actionNameArray))
        (for [index (range 0 size)]
          (setv actionNameString (get actionNameArray index))
          (setv genericProfileAction (hashMap.get actionNameString))
          (setv genericProfileActionScript (genericProfileAction.getGenericProfileActionScript))
          (setv vector (genericProfileActionScript.getProfileActionConditionInterfaceVector)))
        (cacheInterface.get anyType))
      (self.logUtil.putF self.IMAGE_NOT_AVAILABLE self self.PROCESS_DATA_WORKER_RESULTS))
    None)
  (defn process [self]
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.PROCESS)
    (self.startDataWorkers)
    (self.processDataWorkerResults)
    None)
  (defn getGenericProfileActions [self]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions [GenericProfileActions])
    (return self.genericProfileActions))
  (defn setGenericProfileActions [self #^ GenericProfileActions genericProfileActions]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions [GenericProfileActions])
    (setv self.genericProfileActions genericProfileActions)
    None))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.input.automation.module.InputAutomationActionInterface import InputAutomationActionInterface
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction import GenericProfileAction
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions import GenericProfileActions
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript import GenericProfileActionScript
; from org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton import CapturedBufferedImagesCacheSingleton
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.cache.J2SECacheInterface import J2SECacheInterface
; from org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface import ImageComparatorConstraintsInterface
; from org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface import MotionRectangleConstraintsInterface

