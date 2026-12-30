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
; package org.allbinary.input.automation.actions.script.condition.processors.input
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(defclass KeyboardInputAutomationProcessor []
  (defn __init__ [self]
    None)
  (defn [staticmethod] process [#^ KeyboardActionScriptInputInterface keyActionScriptInputInterface]
    (import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) START)) None) _js "null") (if (is-not (setx _js (str keyActionScriptInputInterface)) None) _js "null")) "KeyInputAutomationProcessor" commonStrings.PROCESS)
    (setv inputRobotInterface (keyActionScriptInputInterface.getInputRobotInterface))
    (setv integer (keyActionScriptInputInterface.getKeyArray))
    (if (= (keyActionScriptInputInterface.getDelayBetweenKeys) 0)
      (do
        (for [index (range 0 (len (keyActionScriptInputInterface.getKeyArray)))]
          (when (java_predicate keyActionScriptInputInterface "isPress")
            (inputRobotInterface.keyPress (get integer index))))
        (time.sleep (/ (keyActionScriptInputInterface.getTime) 1000))
        (for [index (range (if (and (<= (setx _jw (- (len (keyActionScriptInputInterface.getKeyArray)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
          (when (java_predicate keyActionScriptInputInterface "isRelease")
            (inputRobotInterface.keyRelease (get integer index)))))
      (for [index (range 0 (len (keyActionScriptInputInterface.getKeyArray)))]
        (when (java_predicate keyActionScriptInputInterface "isPress")
          (inputRobotInterface.keyPress (get integer index)))
        (time.sleep (/ (keyActionScriptInputInterface.getTime) 1000))
        (when (java_predicate keyActionScriptInputInterface "isRelease")
          (inputRobotInterface.keyRelease (get integer index)))
        (setv timeHelper (TimeDelayHelper (keyActionScriptInputInterface.getDelayBetweenKeys)))
        (setv toLong 0)
        (while (or (not (java_predicate timeHelper "isTimeTNT")) (> toLong 6000))
          (setv toLong (if (!= toLong 2147483647) (+ toLong 1) (- 2147483648)))
          (time.sleep (/ 50 1000)))))
    None))

; from org.allbinary.input.automation.robot.InputRobotInterface import InputRobotInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

