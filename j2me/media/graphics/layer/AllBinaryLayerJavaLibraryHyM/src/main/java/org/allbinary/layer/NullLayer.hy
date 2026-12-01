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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.layer.Layer [Layer])
(defclass [java_inherited_overloads] NullLayer [Layer]
  (setv #^ NullLayer instance None)
  (defn [staticmethod] getInstance []
    (return NullLayer.instance))
  (defn __init__ [self]
    (. (super) (__init__ 0 0))
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
(defn _NullLayer_instance []
  (return (NullLayer)))

(lazy_static NullLayer "instance" _NullLayer_instance)

