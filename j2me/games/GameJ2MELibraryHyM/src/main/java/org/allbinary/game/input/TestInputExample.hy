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
; package org.allbinary.game.input
(import __future__ [annotations])
(import org.allbinary.game.input.TestInputInterface [TestInputInterface])
(defclass TestInputExample [TestInputInterface]
  (defn _init_fields [self]
    (when (not-in "testValue" (vars self))
      (setv self.testValue 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn up [self]
    None)
  (defn down [self]
    None)
  (defn left [self]
    (+= self.testValue 1)
    None)
  (defn right [self]
    (-= self.testValue 1)
    None)
  (defn strafeLeft [self]
    None)
  (defn strafeRight [self]
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn paintThreed [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics

