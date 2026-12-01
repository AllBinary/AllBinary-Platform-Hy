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
; package org.allbinary.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.cache.BaseCircularPool [BaseCircularPool])
(defclass [java_inherited_overloads] AllBinaryLayerCircularPool [BaseCircularPool]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn initAllBinaryLayerCircularPool [self allbinaryLayerFactoryInterface total]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance total))
    (setv self.OBJECT_ARRAY (* [None] total))
    (for [localIndex (range 0 total)]
      (setv (get self.OBJECT_ARRAY localIndex) (allbinaryLayerFactoryInterface.getInstance)))
    None))

; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

