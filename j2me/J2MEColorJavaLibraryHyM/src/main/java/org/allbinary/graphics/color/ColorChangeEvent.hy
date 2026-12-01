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
; package org.allbinary.graphics.color
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] ColorChangeEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicColor" None))
    None)
  (defn _init_fields [self]
    (setv self.basicColor (. (BasicColorFactory.getInstance) WHITE))
    None)
  (defn __init__ [self anyType]
    (__class__._java_defaults self)
    (. (super) (__init__ anyType))
    (__class__._init_fields self)
    None)
  (defn setBasicColorP [self basicColor]
    (setv self.basicColor basicColor)
    None)
  (defn getBasicColorP [self]
    (return self.basicColor)))

(import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])

