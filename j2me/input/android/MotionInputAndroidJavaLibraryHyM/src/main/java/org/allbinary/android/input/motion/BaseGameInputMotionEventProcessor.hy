;
; AllBinary Open License Version 1
; Copyright (c) 2009 AllBinary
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
; package org.allbinary.android.input.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.android.input.motion.MotionEventProcessor [MotionEventProcessor])
(defclass [java_inherited_overloads] BaseGameInputMotionEventProcessor [MotionEventProcessor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "gameMotionGestureListener" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "gameMotionGestureListener" (vars self))
      (setv self.gameMotionGestureListener None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.motion.gesture.observer.GameMotionGestureListener [GameMotionGestureListener])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory [MotionGestureReceiveInterfaceFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.gameMotionGestureListener (GameMotionGestureListener (MotionGestureReceiveInterfaceFactory.getInstance)))
    (self.addListener)
    None)
  (defn process [self #^ MotionEvent motionEvent]
    (import android.view.MotionEvent [MotionEvent])
    None)
  (defn addListener [self]
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (setv motionGesturesHandler (BasicMotionGesturesHandler.getInstance))
    (motionGesturesHandler.addListenerInterface self.gameMotionGestureListener)
    None))

; from android.view.MotionEvent import MotionEvent
; from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
; from org.allbinary.input.motion.gesture.observer.GameMotionGestureListener import GameMotionGestureListener
; from org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory import MotionGestureReceiveInterfaceFactory
; from org.allbinary.string.CommonStrings import CommonStrings

