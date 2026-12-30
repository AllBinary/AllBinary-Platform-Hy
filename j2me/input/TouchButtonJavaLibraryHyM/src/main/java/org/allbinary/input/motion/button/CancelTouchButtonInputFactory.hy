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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CancelTouchButtonInputFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (setv self.cancelInputArray (* [None] (. (InputFactory.getInstance) MAX)))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is CancelTouchButtonInputFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv CancelTouchButtonInputFactory.instance (CancelTouchButtonInputFactory)))
    (return CancelTouchButtonInputFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (__class__._init_fields self)
    (setv basicTouchInputFactory (BasicTouchInputFactory.getInstance))
    (for [index (range (if (and (<= (setx _jw (- (len self.cancelInputArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv (get self.cancelInputArray index) basicTouchInputFactory.NONE))
    (setv (get self.cancelInputArray (basicTouchInputFactory.UP.getSourceId)) basicTouchInputFactory.DOWN)
    (setv (get self.cancelInputArray (basicTouchInputFactory.DOWN.getSourceId)) basicTouchInputFactory.UP)
    (setv (get self.cancelInputArray (basicTouchInputFactory.LEFT.getSourceId)) basicTouchInputFactory.RIGHT)
    (setv (get self.cancelInputArray (basicTouchInputFactory.RIGHT.getSourceId)) basicTouchInputFactory.LEFT)
    None)
  (defn getCancel [self #^ TouchButtonInput touchButtonInput]
    (return (get self.cancelInputArray (touchButtonInput.getSourceId)))))

; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.logic.NullUtil import NullUtil
(defn _CancelTouchButtonInputFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static CancelTouchButtonInputFactory "instance" _CancelTouchButtonInputFactory_instance)

