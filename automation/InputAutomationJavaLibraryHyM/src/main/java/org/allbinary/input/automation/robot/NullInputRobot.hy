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
  (defn keyPress [self keycode]
    (self.logUtil.putF (+ "KeyCode: " (str keycode)) self "keyPress")
    None)
  (defn keyRelease [self keycode]
    (self.logUtil.putF (+ "KeyCode: " (str keycode)) self "keyRelease")
    None)
  (defn mouseMove_j2 [self x y]
    (self.logUtil.putF (+ "X: " (str x) " Y: " (str y)) self "mouseMove")
    None)
  (defn mousePress [self buttons]
    (self.logUtil.putF (+ "Buttons: " (str buttons)) self "mousePress")
    None)
  (defn mouseRelease [self buttons]
    (self.logUtil.putF (+ "Buttons: " (str buttons)) self "mouseRelease")
    None)
  (defn createScreenCapture [self screenRect]
    (return None))
  (defn delay [self ms]
    None)
  (defn getAutoDelay [self]
    (return (- 1)))
  (defn getPixelColor [self x y]
    (return None))
  (defn isAutoWaitForIdle [self]
    (return False))
  (defn mouseWheel [self wheelAmt]
    None)
  (defn setAutoDelay [self ms]
    None)
  (defn setAutoWaitForIdle [self isOn]
    None)
  (defn toString [self]
    (return "DirectXWindowsInputRobot"))
  (defn __str__ [self]
    (return (self.toString)))
  (defn waitForIdle [self]
    None)
  (defn mouseMove_j1 [self point]
    (java_super_call (super) "mouseMove" point)
    None)
  (defn mouseMove [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMove #* args))))
  (defn mouseMoveToTarget_j1 [self rectangle]
    (java_super_call (super) "mouseMoveToTarget" rectangle)
    None)
  (defn mouseMoveToTarget_j3 [self rectangle x y]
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

