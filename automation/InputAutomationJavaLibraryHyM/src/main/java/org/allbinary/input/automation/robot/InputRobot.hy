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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
(defclass InputRobot [InputRobotInterface]
  (setv #^ str NAME "Java Robot")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "robot" (vars self))
      (setv self.robot None))
    None)
  (defn __init__ [self graphicsDevice]
    (__class__._init_fields self)
    (setv self.robot (Robot graphicsDevice))
    None)
  (defn getName [self]
    (return InputRobot.NAME))
  (defn getHelpSet [self]
    (return None))
  (defn getMousePoint [self]
    (setv point (. (MouseInfo.getPointerInfo) (getLocation)))
    (return point))
  (defn mouseMoveToTarget_j3 [self rectangle x y]
    (import org.allbinary.input.automation.PointHelper [PointHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv point (PointHelper.getCenterPoint rectangle))
    (self.robot.mouseMove (+ point.x x) (+ point.y y))
    (setv message (str (. (StringMaker) (append "Moved Mouse To: x: ") (appendint (int point.x)) (append " y: ") (appendint (int point.y)) (append " in the middle of: ") (append (. (StringUtil.getInstance) (toString rectangle))))))
    (self.logUtil.putF message self "moveMouseToTarget")
    None)
  (defn mouseMove_j1 [self point]
    (self.mouseMove point.x point.y)
    None)
  (defn mouseMove_j2_1 [self x y]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.robot.mouseMove x y)
    (setv message (str (. (StringMaker) (append "Moved Mouse To: x: ") (appendint x) (append " y: ") (appendint y))))
    (self.logUtil.putF message self "moveMouse")
    None)
  (defn mouseMoveToTarget_j1 [self rectangle]
    (self.mouseMoveToTarget rectangle 0 0)
    None)
  (defn mouseMoveToTarget [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMoveToTarget_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMoveToTarget #* args))))
  (defn createScreenCapture [self screenRect]
    (return (self.robot.createScreenCapture screenRect)))
  (defn delay [self ms]
    (self.robot.delay ms)
    None)
  (defn getAutoDelay [self]
    (return (self.robot.getAutoDelay)))
  (defn getPixelColor [self x y]
    (return (self.robot.getPixelColor x y)))
  (defn isAutoWaitForIdle [self]
    (return (java_predicate self.robot "isAutoWaitForIdle")))
  (defn keyPress [self keycode]
    (self.robot.keyPress keycode)
    None)
  (defn keyRelease [self keycode]
    (self.robot.keyRelease keycode)
    None)
  (defn mouseMove_j2_2 [self x y]
    (self.robot.mouseMove x y)
    None)
  (defn mouseMove [self #* args]
    (when (and (= (len args) 2) True (isinstance (get args 0) int) (not (isinstance (get args 0) bool)) (isinstance (get args 1) int) (not (isinstance (get args 1) bool)))
      (return ((. (get __class__.__dict__ "mouseMove_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "mouseMove_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "mouseMove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMove #* args))))
  (defn mousePress [self buttons]
    (self.robot.mousePress buttons)
    None)
  (defn mouseRelease [self buttons]
    (self.robot.mouseRelease buttons)
    None)
  (defn mouseWheel [self wheelAmt]
    (self.robot.mouseWheel wheelAmt)
    None)
  (defn setAutoDelay [self ms]
    (self.robot.setAutoDelay ms)
    None)
  (defn setAutoWaitForIdle [self isOn]
    (self.robot.setAutoWaitForIdle isOn)
    None)
  (defn toString [self]
    (return (str self.robot)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn waitForIdle [self]
    (self.robot.waitForIdle)
    None)
  (defn on [self]
    None)
  (defn off [self]
    None))

; from java.awt.Robot import Robot
; from java.awt.GraphicsDevice import GraphicsDevice
; from java.awt.MouseInfo import MouseInfo
; from java.awt.Point import Point
; from java.awt.Rectangle import Rectangle
; from java.awt.Color import Color
; from java.awt.image.BufferedImage import BufferedImage
; from javax.help.HelpSet import HelpSet
; from org.allbinary.input.automation.PointHelper import PointHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil

