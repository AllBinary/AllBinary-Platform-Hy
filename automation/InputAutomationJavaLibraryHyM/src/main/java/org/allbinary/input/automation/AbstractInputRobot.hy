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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass AbstractInputRobot []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "helpSet" (vars self))
      (setv self.helpSet None))
    None)
  (defn __init__ [self #^ HelpSet helpSet]
    (__class__._init_fields self)
    (self.setHelpSet helpSet)
    None)
  (defn getHelpSet [self]
    (return self.helpSet))
  (defn mouseMove_j1 [self #^ Point point]
    (self.mouseMove point.x point.y)
    (self.logUtil.putF (+ "Moved Mouse To: x: " (java_str point.x) " y: " (java_str point.y)) self "moveMouse")
    None)
  (defn mouseMoveToTarget_j3 [self #^ Rectangle rectangle #^ int x #^ int y]
    (import org.allbinary.input.automation.PointHelper [PointHelper])
    (setv point (PointHelper.getCenterPoint rectangle))
    (self.mouseMove (+ point.x x) (+ point.y y))
    (self.logUtil.putF (+ "Moved Mouse To: x: " (java_str point.x) " y: " (java_str point.y) " in the middle of: " (java_str rectangle)) self "moveMouseToTarget")
    None)
  (defn mouseMoveToTarget_j1 [self #^ Rectangle rectangle]
    (self.mouseMoveToTarget rectangle 0 0)
    None)
  (defn mouseMoveToTarget [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMoveToTarget_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMoveToTarget #* args))))
  (defn mouseMove_j2 [self #^ int x #^ int y]
    (raise (RuntimeError)))
  (defn mouseMove [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMove #* args))))
  (defn setHelpSet [self #^ HelpSet helpSet]
    (setv self.helpSet helpSet)
    None))

; from java.awt.Point import Point
; from java.awt.Rectangle import Rectangle
; from javax.help.HelpSet import HelpSet
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

