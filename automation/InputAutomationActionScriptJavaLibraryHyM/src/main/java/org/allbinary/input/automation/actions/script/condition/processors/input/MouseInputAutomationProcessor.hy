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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(defclass MouseInputAutomationProcessor []
  (defn __init__ [self]
    None)
  (defn [staticmethod] process [#^ MouseActionScriptInputInterface mouseActionScriptInputInterface]
    (import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (logUtil.putF (str (. (StringMaker) (append "Start - Processing Mouse Input at: ") (append (str (mouseActionScriptInputInterface.getPoint))) (append " clicks: ") (appendint (int (mouseActionScriptInputInterface.getButtonClicks))))) "MouseInputAutomationProcessor" commonStrings.PROCESS)
    (setv inputRobotInterface (mouseActionScriptInputInterface.getInputRobotInterface))
    (when (and (!= (. (mouseActionScriptInputInterface.getPoint) x) (- 1)) (!= (. (mouseActionScriptInputInterface.getPoint) y) (- 1)))
      (inputRobotInterface.mouseMove (mouseActionScriptInputInterface.getPoint)))
    (time.sleep (/ (mouseActionScriptInputInterface.getTime) 1000))
    (when (!= (mouseActionScriptInputInterface.getButtonClicks) 0)
      (inputRobotInterface.mousePress (mouseActionScriptInputInterface.getButtonClicks))
      (time.sleep (/ (mouseActionScriptInputInterface.getTime) 1000))
      (inputRobotInterface.mouseRelease (mouseActionScriptInputInterface.getButtonClicks)))
    (time.sleep (/ (mouseActionScriptInputInterface.getTime) 1000))
    None))

; from org.allbinary.input.automation.robot.InputRobotInterface import InputRobotInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings

