; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.math.Angle [Angle])
(defclass [java_inherited_overloads] NamedAngle [Angle]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "name" None))
    None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self angle name]
    (__class__._java_defaults self)
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (. (super) (__init__ angle))
    (__class__._init_fields self)
    (setv self.name name)
    None))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsProperty import JsProperty
; from jsinterop.annotations.JsConstructor import JsConstructor

