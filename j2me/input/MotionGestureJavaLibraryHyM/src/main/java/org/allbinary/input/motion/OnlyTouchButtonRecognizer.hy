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
; package org.allbinary.input.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.input.motion.MotionRecognizer [MotionRecognizer])
(defclass [java_inherited_overloads] OnlyTouchButtonRecognizer [MotionRecognizer]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "touchButtonRecognizer" None))
    (. (vars self) (setdefault "touchButtonProcessing" False))
    None)
  (defn _init_fields [self]
    (when (not-in "touchButtonRecognizer" (vars self))
      (setv self.touchButtonRecognizer None))
    (setv self.touchButtonProcessing False)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.motion.button.TouchButtonRecognizer [TouchButtonRecognizer])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.touchButtonRecognizer (TouchButtonRecognizer))
    None)
  (defn processStartMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (when (self.touchButtonRecognizer.pressTouchButtonInput x y deviceId)
      (setv self.touchButtonProcessing True))
    None)
  (defn processEndMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (when self.touchButtonProcessing
      (setv self.touchButtonProcessing False))
    (when (self.touchButtonRecognizer.releaseTouchButtonInput x y deviceId)
      (return))
    None)
  (defn processDraggedMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (when self.touchButtonProcessing
      (self.touchButtonRecognizer.pressTouchButtonInput x y deviceId))
    None))

; from org.allbinary.input.motion.button.TouchButtonRecognizer import TouchButtonRecognizer

