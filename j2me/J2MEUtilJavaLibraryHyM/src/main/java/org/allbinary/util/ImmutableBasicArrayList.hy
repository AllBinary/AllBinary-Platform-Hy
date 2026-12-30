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
; package org.allbinary.util
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.util.BasicArrayListS [BasicArrayListS])
(defclass [java_inherited_overloads] ImmutableBasicArrayList [BasicArrayListS]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "name" None))
    None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self #^ str name #^ int size]
    (__class__._java_defaults self)
    (. (super) (__init__ size))
    (__class__._init_fields self)
    (setv self.name name)
    None)
  (defn add [self #^ object e]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log self.name self)
    (return True))
  (defn addAt [self #^ int index #^ object element]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log self.name self)
    None)
  (defn toString [self]
    (return self.name))
  (defn __str__ [self]
    (return (self.toString))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil

