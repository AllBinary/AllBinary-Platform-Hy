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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.displayable.canvas.CommandFormInputProcessor [CommandFormInputProcessor])
(defclass [java_inherited_overloads] PopupCommandFormInputProcessor [CommandFormInputProcessor]
  (defn __init__ [self #^ BasicArrayList gameKeyEventList #^ int playerInputId #^ MyCanvas gameCanvas #^ ScrollSelectionForm form #^ PopupMenuInputProcessor popupMenuInputProcessor]
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ gameKeyEventList playerInputId gameCanvas form))
    None)
  (defn processInput [self #^ int key]
    (return (java_super_call (super) "processInput" key)))
  (defn processMotionInput [self #^ MotionGestureEvent motionGestureEvent]
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (java_super_call (super) "processMotionInput" motionGestureEvent)
    None))

; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
; from org.allbinary.util.BasicArrayList import BasicArrayList

