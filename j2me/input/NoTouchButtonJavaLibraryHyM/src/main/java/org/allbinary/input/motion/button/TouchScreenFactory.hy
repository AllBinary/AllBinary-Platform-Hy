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
(defclass TouchScreenFactory []
  (setv #^ TouchScreenFactory SINGLETON None)
  (defn _init_fields [self]
    (when (not-in "multiTouch" (vars self))
      (setv self.multiTouch False))
    (when (not-in "touch" (vars self))
      (setv self.touch False))
    (setv self.touchScreenType (. (TouchScreenTypesFactory.getInstance) NOTOUCH))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return TouchScreenFactory.SINGLETON))
  (defn isMultiTouch [self]
    (return self.multiTouch))
  (defn setTouch [self #^ bool touch]
    None)
  (defn isTouch [self]
    (return self.touch))
  (defn getTouchScreenType [self]
    (return self.touchScreenType)))

(import org.allbinary.input.motion.button.TouchScreenTypesFactory [TouchScreenTypesFactory])
(defn _TouchScreenFactory_SINGLETON []
  (return (TouchScreenFactory)))

(lazy_static TouchScreenFactory "SINGLETON" _TouchScreenFactory_SINGLETON)

