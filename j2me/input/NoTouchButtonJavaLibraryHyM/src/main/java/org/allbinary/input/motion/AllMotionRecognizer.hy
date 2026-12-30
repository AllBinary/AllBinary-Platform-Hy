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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass AllMotionRecognizer []
  (setv #^ int index 0)
  (defn _init_fields [self]
    (when (not-in "id" (vars self))
      (setv self.id 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (setv self.id (or (setattr AllMotionRecognizer "index" (if (< (setx _jo1 AllMotionRecognizer.index) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1))
    None)
  (defn processStartMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    None)
  (defn processEndMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    None)
  (defn processDraggedMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    None)
  (defn processMovedMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    None)
  (defn processScrolledMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    None)
  (defn getId [self]
    (return self.id)))


