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
(import org.allbinary.logic.util.cache.BaseCircularPool [BaseCircularPool])
(defclass [java_inherited_overloads] AllBinaryEventCircularPool [BaseCircularPool]
  (defn __init__ [self max]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__))
    (setv self.OBJECT_ARRAY (* [None] max))
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance max))
    None)
  (defn initAllBinaryEventCircularPool [self allBinaryEventObjectFactoryInterface]
    (self.circularIndexUtil.setIndex 0)
    (setv size (self.circularIndexUtil.getSize))
    (for [index (range 0 size)]
      (setv (get self.OBJECT_ARRAY index) (allBinaryEventObjectFactoryInterface.getInstance)))
    None))

; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

