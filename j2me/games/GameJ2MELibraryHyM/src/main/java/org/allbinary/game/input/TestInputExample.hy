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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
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
    (setv self.testValue (if (!= self.testValue 2147483647) (+ self.testValue 1) (- 2147483648)))
    None)
  (defn right [self]
    (setv self.testValue (if (!= self.testValue (- 2147483648)) (- self.testValue 1) 2147483647))
    None)
  (defn strafeLeft [self]
    None)
  (defn strafeRight [self]
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics

