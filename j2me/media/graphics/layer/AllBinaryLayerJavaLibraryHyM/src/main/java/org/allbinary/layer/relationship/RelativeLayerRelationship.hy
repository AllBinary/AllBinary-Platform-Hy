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
; package org.allbinary.layer.relationship
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
(defclass [java_inherited_overloads] RelativeLayerRelationship [RelativeRelationship]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "layer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.layer AllBinaryLayer.NULL_ALLBINARY_LAYER)
    None)
  (defn __init__ [self layer point typesAllowedList]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ point typesAllowedList))
    (__class__._init_fields self)
    (setv self.layer layer)
    None)
  (defn getX [self]
    (return (+ (self.layer.getXP) (java_super_call (super) "getX"))))
  (defn getY [self]
    (return (+ (self.layer.getYP) (java_super_call (super) "getY"))))
  (defn getZ [self]
    (return (+ (self.layer.getZP) (java_super_call (super) "getZ")))))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.util.BasicArrayList import BasicArrayList

