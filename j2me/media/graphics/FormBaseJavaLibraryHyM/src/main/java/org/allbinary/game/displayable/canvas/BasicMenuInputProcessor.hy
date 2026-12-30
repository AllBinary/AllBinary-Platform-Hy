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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
(import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener [BaseMotionGestureEventListener])
(defclass [java_inherited_overloads] BasicMenuInputProcessor [#* (java_bases PlayerGameInput BaseMotionGestureEventListener)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "motionGestureEventList" None))
    (. (vars self) (setdefault "canvas" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.NullCanvas [NullCanvas])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.motionGestureEventList (BasicArrayListD))
    (setv self.canvas NullCanvas.NULL_CANVAS)
    None)
  (defn __init__ [self #^ BasicArrayList gameKeyEventList #^ int playerInputId #^ Canvas gameCanvas]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__ gameKeyEventList (BasicArrayListD) playerInputId))
    (__class__._init_fields self)
    (setv self.canvas gameCanvas)
    None)
  (defn onMotionGestureEvent [self #^ MotionGestureEvent motionGestureEvent]
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (self.motionGestureEventList.add motionGestureEvent)
    None)
  (defn onScrolledMotionGestureEvent [self #^ MotionGestureEvent motionGestureEvent]
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    None)
  (defn setCanvas [self #^ MyCanvas canvas]
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (setv self.canvas canvas)
    None)
  (defn getCanvas [self]
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (return self.canvas))
  (defn processInputList [self]
    (return (- 1))))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.NullCanvas import NullCanvas
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

