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
; package org.allbinary.input.automation.robot
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.AbstractInputRobot [AbstractInputRobot])
(import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
(defclass [java_inherited_overloads] NullInputRobot [#* (java_bases AbstractInputRobot InputRobotInterface)]
  (setv #^ str LIBRARY_NAME "null")
  (setv #^ str NAME "NULL")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__ None))
    (__class__._init_fields self)
    None)
  (defn getName [self]
    (return NullInputRobot.NAME))
  (defn getHelpSet [self]
    (return None))
  (defn getMousePoint [self]
    (import org.allbinary.input.automation.PointFactory [PointFactory])
    (return (PointFactory.getInstance 0 0)))
  (defn keyPress [self #^ int keycode]
    (self.logUtil.putF (+ "KeyCode: " (java_str keycode)) self "keyPress")
    None)
  (defn keyRelease [self #^ int keycode]
    (self.logUtil.putF (+ "KeyCode: " (java_str keycode)) self "keyRelease")
    None)
  (defn mouseMove_j2 [self #^ int x #^ int y]
    (self.logUtil.putF (+ "X: " (java_str x) " Y: " (java_str y)) self "mouseMove")
    None)
  (defn mousePress [self #^ int buttons]
    (self.logUtil.putF (+ "Buttons: " (java_str buttons)) self "mousePress")
    None)
  (defn mouseRelease [self #^ int buttons]
    (self.logUtil.putF (+ "Buttons: " (java_str buttons)) self "mouseRelease")
    None)
  (defn createScreenCapture [self #^ Rectangle screenRect]
    (return None))
  (defn delay [self #^ int ms]
    None)
  (defn getAutoDelay [self]
    (return (- 1)))
  (defn getPixelColor [self #^ int x #^ int y]
    (return None))
  (defn isAutoWaitForIdle [self]
    (return False))
  (defn mouseWheel [self #^ int wheelAmt]
    None)
  (defn setAutoDelay [self #^ int ms]
    None)
  (defn setAutoWaitForIdle [self #^ bool isOn]
    None)
  (defn toString [self]
    (return "DirectXWindowsInputRobot"))
  (defn __str__ [self]
    (return (self.toString)))
  (defn waitForIdle [self]
    None)
  (defn mouseMove_j1 [self #^ Point point]
    (java_super_call (super) "mouseMove" point)
    None)
  (defn mouseMove [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMove #* args))))
  (defn mouseMoveToTarget_j1 [self #^ Rectangle rectangle]
    (java_super_call (super) "mouseMoveToTarget" rectangle)
    None)
  (defn mouseMoveToTarget_j3 [self #^ Rectangle rectangle #^ int x #^ int y]
    (java_super_call (super) "mouseMoveToTarget" rectangle x y)
    None)
  (defn mouseMoveToTarget [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMoveToTarget_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMoveToTarget #* args)))))

; from java.awt.Point import Point
; from java.awt.Rectangle import Rectangle
; from java.awt.Color import Color
; from java.awt.image.BufferedImage import BufferedImage
; from javax.help.HelpSet import HelpSet
; from org.allbinary.input.automation.PointFactory import PointFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

