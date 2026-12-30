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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass InputRobotInterface []
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn getHelpSet [self]
    (raise (NotImplementedError)))
  (defn createScreenCapture [self #^ Rectangle screenRect]
    (raise (NotImplementedError)))
  (defn delay [self #^ int ms]
    (raise (NotImplementedError)))
  (defn getAutoDelay [self]
    (raise (NotImplementedError)))
  (defn getPixelColor [self #^ int x #^ int y]
    (raise (NotImplementedError)))
  (defn isAutoWaitForIdle [self]
    (raise (NotImplementedError)))
  (defn keyPress [self #^ int keycode]
    (raise (NotImplementedError)))
  (defn keyRelease [self #^ int keycode]
    (raise (NotImplementedError)))
  (defn getMousePoint [self]
    (raise (NotImplementedError)))
  (defn mouseMove_j2 [self #^ int x #^ int y]
    (raise (NotImplementedError)))
  (defn mousePress [self #^ int buttons]
    (raise (NotImplementedError)))
  (defn mouseRelease [self #^ int buttons]
    (raise (NotImplementedError)))
  (defn mouseWheel [self #^ int wheelAmt]
    (raise (NotImplementedError)))
  (defn setAutoDelay [self #^ int ms]
    (raise (NotImplementedError)))
  (defn setAutoWaitForIdle [self #^ bool isOn]
    (raise (NotImplementedError)))
  (defn toString [self]
    (raise (NotImplementedError)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn waitForIdle [self]
    (raise (NotImplementedError)))
  (defn mouseMove_j1 [self #^ Point point]
    (raise (NotImplementedError)))
  (defn mouseMove [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMove #* args))))
  (defn mouseMoveToTarget_j1 [self #^ Rectangle rectangle]
    (raise (NotImplementedError)))
  (defn mouseMoveToTarget_j3 [self #^ Rectangle rectangle #^ int x #^ int y]
    (raise (NotImplementedError)))
  (defn mouseMoveToTarget [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMoveToTarget_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMoveToTarget #* args)))))

; from java.awt.Rectangle import Rectangle
; from java.awt.Color import Color
; from java.awt.Point import Point
; from java.awt.image.BufferedImage import BufferedImage
; from javax.help.HelpSet import HelpSet

