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
(defclass MotionGestureToMotionGestureActionAssociation []
  (defn _init_fields [self]
    (when (not-in "list_" (vars self))
      (setv self.list_ None))
    (when (not-in "motionGestureAction" (vars self))
      (setv self.motionGestureAction None))
    None)
  (defn __init__ [self list_ commandAction]
    (import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.list_ list_)
    (setv self.motionGestureAction commandAction)
    None)
  (defn getMotionGesture [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_))
  (defn setMotionGestures [self list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.list_ list_)
    None)
  (defn getCommandAction [self]
    (import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
    (return self.motionGestureAction))
  (defn setMotionGestureAction [self commandAction]
    (import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
    (setv self.motionGestureAction commandAction)
    None)
  (defn isMotionGestureArrayEquals [self aList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (aList.size))
    (when (!= (self.list_.size) size)
      (return False))
    (for [i (range (- size 1) (- 0 1) (- 1))]
      (when (!= (get aList.objectArray i) (get self.list_.objectArray i))
        (return False)))
    (return True)))

; from org.allbinary.game.input.CompleteMotionGestureInputEvent import CompleteMotionGestureInputEvent
; from org.allbinary.util.BasicArrayList import BasicArrayList

