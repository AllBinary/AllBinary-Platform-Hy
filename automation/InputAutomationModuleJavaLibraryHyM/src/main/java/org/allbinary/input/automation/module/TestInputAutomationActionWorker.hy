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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import org.allbinary.input.automation.module.AbstractInputAutomationWorker [AbstractInputAutomationWorker])
(defclass [java_inherited_overloads] TestInputAutomationActionWorker [AbstractInputAutomationWorker]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "sleep" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "sleep" (vars self))
      (setv self.sleep 0))
    None)
  (defn __init__ [self #^ int sleep #^ InputAutomationActionInterface inputAutomationActionInterface #^ ImageComparatorConstraintsInterface imageComparatorConstraintsInterface #^ MotionRectangleConstraintsInterface motionRectangleConstraintsInterface]
    (__class__._java_defaults self)
    (import org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface [ImageComparatorConstraintsInterface])
    (import org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface [MotionRectangleConstraintsInterface])
    (. (super) (__init__ inputAutomationActionInterface))
    (__class__._init_fields self)
    (self.logUtil.putF "BasicTestAttackWorder" self self.commonStrings.CONSTRUCTOR)
    (setv self.sleep sleep)
    None)
  (defn processBetweenWorkers [self]
    (time.sleep (/ 2000 1000))
    None)
  (defn process [self]
    (import java.util.Set [Set])
    (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
    (import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.PROCESS)
    (setv hashtable (. (InputRobotFactory.getInstance) (get)))
    (setv set (hashtable.keySet))
    (setv inputTypeNameArray (set.toArray))
    (setv size (len inputTypeNameArray))
    (for [index (range 0 size)]
      (setv inputTypeNameString (get inputTypeNameArray index))
      (setv robot (hashtable.get inputTypeNameString))
      (when (> self.sleep 0)
        (time.sleep (/ self.sleep 1000))))
    None))

; from java.util.Set import Set
; from org.allbinary.input.automation.robot.InputRobotFactory import InputRobotFactory
; from org.allbinary.input.automation.robot.InputRobotInterface import InputRobotInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface import ImageComparatorConstraintsInterface
; from org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface import MotionRectangleConstraintsInterface
; from org.allbinary.util.ABHashtable import ABHashtable

