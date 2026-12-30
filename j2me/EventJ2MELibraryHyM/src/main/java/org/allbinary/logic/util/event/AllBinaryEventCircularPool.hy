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
; package org.allbinary.logic.util.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.cache.BaseCircularPool [BaseCircularPool])
(defclass [java_inherited_overloads] AllBinaryEventCircularPool [BaseCircularPool]
  (defn __init__ [self #^ int max]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__))
    (setv self.OBJECT_ARRAY (* [None] max))
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance max))
    None)
  (defn initAllBinaryEventCircularPool [self #^ AllBinaryEventObjectFactoryInterface allBinaryEventObjectFactoryInterface]
    (self.circularIndexUtil.setIndex 0)
    (setv size (self.circularIndexUtil.getSize))
    (for [index (range 0 size)]
      (self.OBJECT_ARRAY.__setitem__ index (allBinaryEventObjectFactoryInterface.getInstance)))
    None))

; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

