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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass MotionGestureToMotionGestureActionAssociation []
  (defn _init_fields [self]
    (when (not-in "list_" (vars self))
      (setv self.list_ None))
    (when (not-in "motionGestureAction" (vars self))
      (setv self.motionGestureAction None))
    None)
  (defn __init__ [self #^ BasicArrayList list_ #^ CompleteMotionGestureInputEvent commandAction]
    (import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.list_ list_)
    (setv self.motionGestureAction commandAction)
    None)
  (defn getMotionGesture [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_))
  (defn setMotionGestures [self #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.list_ list_)
    None)
  (defn getCommandAction [self]
    (import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
    (return self.motionGestureAction))
  (defn setMotionGestureAction [self #^ CompleteMotionGestureInputEvent commandAction]
    (import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
    (setv self.motionGestureAction commandAction)
    None)
  (defn isMotionGestureArrayEquals [self #^ BasicArrayList aList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (aList.size))
    (when (!= (self.list_.size) size)
      (return False))
    (for [i (range (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (when (is-not (get aList.objectArray i) (get self.list_.objectArray i))
        (return False)))
    (return True)))

; from org.allbinary.game.input.CompleteMotionGestureInputEvent import CompleteMotionGestureInputEvent
; from org.allbinary.util.BasicArrayList import BasicArrayList

