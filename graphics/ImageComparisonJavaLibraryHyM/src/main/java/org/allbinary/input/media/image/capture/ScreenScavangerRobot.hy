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
; package org.allbinary.input.media.image.capture
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ScreenScavangerRobot []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getScreenAsBufferedImages [self]
    (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
    (import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF self.commonStrings.START self "getScreenAsBufferedImages")
    (setv dimScreenSize (. (Toolkit.getDefaultToolkit) (getScreenSize)))
    (setv rectScreenSize (Rectangle dimScreenSize))
    (setv robotHashtable (. (InputRobotFactory.getInstance) (get)))
    (setv bufferedImageArray (* [None] 1))
    (setv index 0)
    (setv inputRobotInterface (robotHashtable.get "Java Robot"))
    (setv (get bufferedImageArray index) (inputRobotInterface.createScreenCapture rectScreenSize))
    (self.logUtil.putF "Finish" self "getScreenAsBufferedImages")
    (return bufferedImageArray)))

; from java.awt.Dimension import Dimension
; from java.awt.Rectangle import Rectangle
; from java.awt.Toolkit import Toolkit
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.input.automation.robot.InputRobotFactory import InputRobotFactory
; from org.allbinary.input.automation.robot.InputRobotInterface import InputRobotInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable

