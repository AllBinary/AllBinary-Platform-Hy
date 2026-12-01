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
; Java interface
(import __future__ [annotations])
(defclass InputRobotInterface []
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn getHelpSet [self]
    (raise (NotImplementedError)))
  (defn createScreenCapture [self screenRect]
    (raise (NotImplementedError)))
  (defn delay [self ms]
    (raise (NotImplementedError)))
  (defn getAutoDelay [self]
    (raise (NotImplementedError)))
  (defn getPixelColor [self x y]
    (raise (NotImplementedError)))
  (defn isAutoWaitForIdle [self]
    (raise (NotImplementedError)))
  (defn keyPress [self keycode]
    (raise (NotImplementedError)))
  (defn keyRelease [self keycode]
    (raise (NotImplementedError)))
  (defn getMousePoint [self]
    (raise (NotImplementedError)))
  (defn mouseMove_j2 [self x y]
    (raise (NotImplementedError)))
  (defn mousePress [self buttons]
    (raise (NotImplementedError)))
  (defn mouseRelease [self buttons]
    (raise (NotImplementedError)))
  (defn mouseWheel [self wheelAmt]
    (raise (NotImplementedError)))
  (defn setAutoDelay [self ms]
    (raise (NotImplementedError)))
  (defn setAutoWaitForIdle [self isOn]
    (raise (NotImplementedError)))
  (defn toString [self]
    (raise (NotImplementedError)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn waitForIdle [self]
    (raise (NotImplementedError)))
  (defn mouseMove_j1 [self point]
    (raise (NotImplementedError)))
  (defn mouseMove [self #* args]
    (setv implementation (__class__.__dict__.get (+ "mouseMove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (mouseMove #* args))))
  (defn mouseMoveToTarget_j1 [self rectangle]
    (raise (NotImplementedError)))
  (defn mouseMoveToTarget_j3 [self rectangle x y]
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

