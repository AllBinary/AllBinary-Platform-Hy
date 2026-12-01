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
; package org.allbinary.input.automation
(import __future__ [annotations])
(defclass AbstractInputRobot []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "helpSet" (vars self))
      (setv self.helpSet None))
    None)
  (defn __init__ [self helpSet]
    (__class__._init_fields self)
    (self.setHelpSet helpSet)
    None)
  (defn getHelpSet [self]
    (return self.helpSet))
  (defn mouseMove_j1 [self point]
    (self.mouseMove point.x point.y)
    (self.logUtil.putF (+ "Moved Mouse To: x: " (str point.x) " y: " (str point.y)) self "moveMouse")
    None)
  (defn mouseMoveToTarget_j3 [self rectangle x y]
    (import org.allbinary.input.automation.PointHelper [PointHelper])
    (setv point (PointHelper.getCenterPoint rectangle))
    (self.mouseMove (+ point.x x) (+ point.y y))
    (self.logUtil.putF (+ "Moved Mouse To: x: " (str point.x) " y: " (str point.y) " in the middle of: " (str rectangle)) self "moveMouseToTarget")
    None)
  (defn mouseMoveToTarget_j1 [self rectangle]
    (self.mouseMoveToTarget rectangle 0 0)
    None)
  (defn mouseMoveToTarget [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMoveToTarget_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMoveToTarget #* args))))
  (defn mouseMove_j2 [self x y]
    (raise (RuntimeError)))
  (defn mouseMove [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMove #* args))))
  (defn setHelpSet [self helpSet]
    (setv self.helpSet helpSet)
    None))

; from java.awt.Point import Point
; from java.awt.Rectangle import Rectangle
; from javax.help.HelpSet import HelpSet
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

