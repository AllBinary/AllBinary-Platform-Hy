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
(import threading)
(defclass KeyboardInputAutomationProcessor []
  (defn __init__ [self]
    None)
  (defn [staticmethod] process [keyActionScriptInputInterface]
    (import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (logUtil.putF (+ (str (. (CommonLabels.getInstance) START)) (str keyActionScriptInputInterface)) "KeyInputAutomationProcessor" commonStrings.PROCESS)
    (setv inputRobotInterface (keyActionScriptInputInterface.getInputRobotInterface))
    (setv integer (keyActionScriptInputInterface.getKeyArray))
    (if (= (keyActionScriptInputInterface.getDelayBetweenKeys) 0)
      (do
        (for [index (range 0 (len (keyActionScriptInputInterface.getKeyArray)))]
          (when (java_predicate keyActionScriptInputInterface "isPress")
            (inputRobotInterface.keyPress (get integer index))))
        (time.sleep (/ (keyActionScriptInputInterface.getTime) 1000))
        (for [index (range (- (len (keyActionScriptInputInterface.getKeyArray)) 1) (- 0 1) (- 1))]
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
          (+= toLong 1)
          (time.sleep (/ 50 1000)))))
    None))

; from org.allbinary.input.automation.robot.InputRobotInterface import InputRobotInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

