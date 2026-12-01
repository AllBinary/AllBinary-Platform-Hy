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
; package org.allbinary.input.motion.gesture
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TouchMotionGestureFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (when (not-in "LEFT" (vars self))
      (setv self.LEFT None))
    (when (not-in "RIGHT" (vars self))
      (setv self.RIGHT None))
    (when (not-in "UP" (vars self))
      (setv self.UP None))
    (when (not-in "DOWN" (vars self))
      (setv self.DOWN None))
    (when (not-in "PRESSED" (vars self))
      (setv self.PRESSED None))
    (when (not-in "RELEASED" (vars self))
      (setv self.RELEASED None))
    (when (not-in "DIAGONAL_DOWN_RIGHT" (vars self))
      (setv self.DIAGONAL_DOWN_RIGHT None))
    (when (not-in "DIAGONAL_DOWN_LEFT" (vars self))
      (setv self.DIAGONAL_DOWN_LEFT None))
    (when (not-in "DIAGONAL_UP_RIGHT" (vars self))
      (setv self.DIAGONAL_UP_RIGHT None))
    (when (not-in "DIAGONAL_UP_LEFT" (vars self))
      (setv self.DIAGONAL_UP_LEFT None))
    (when (not-in "SCROLL_UP" (vars self))
      (setv self.SCROLL_UP None))
    (when (not-in "SCROLL_DOWN" (vars self))
      (setv self.SCROLL_DOWN None))
    (when (not-in "NO_MOTION" (vars self))
      (setv self.NO_MOTION None))
    (when (not-in "LAST_MOTION" (vars self))
      (setv self.LAST_MOTION None))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (= TouchMotionGestureFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv TouchMotionGestureFactory.instance (TouchMotionGestureFactory)))
    (return TouchMotionGestureFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (__class__._init_fields self)
    (setv MAX (. (InputFactory.getInstance) MAX))
    (setv self.LEFT (MotionGestureInput (- MAX 3) "Left Touch"))
    (setv self.RIGHT (MotionGestureInput (- MAX 4) "Right Touch"))
    (setv self.UP (MotionGestureInput (- MAX 5) "Up Touch"))
    (setv self.DOWN (MotionGestureInput (- MAX 6) "Down Touch"))
    (setv self.PRESSED (MotionGestureInput (- MAX 7) "Screen Press"))
    (setv self.RELEASED (MotionGestureInput (- MAX 8) "Released"))
    (setv self.DIAGONAL_DOWN_RIGHT (MotionGestureInput (- MAX 9) "Diagonal Dn R"))
    (setv self.DIAGONAL_DOWN_LEFT (MotionGestureInput (- MAX 10) "Diagonal Dn L"))
    (setv self.DIAGONAL_UP_RIGHT (MotionGestureInput (- MAX 11) "Diagonal Up R"))
    (setv self.DIAGONAL_UP_LEFT (MotionGestureInput (- MAX 12) "Diagonal Up L"))
    (setv self.SCROLL_UP (MotionGestureInput (- MAX 13) "Scroll Up"))
    (setv self.SCROLL_DOWN (MotionGestureInput (- MAX 14) "Scroll Down"))
    (setv self.NO_MOTION (MotionGestureInput (- MAX 2) "No Motion"))
    (setv self.LAST_MOTION (MotionGestureInput (- MAX 19) "Last Motion"))
    None))

; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.logic.NullUtil import NullUtil
(defn _TouchMotionGestureFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static TouchMotionGestureFactory "instance" _TouchMotionGestureFactory_instance)

