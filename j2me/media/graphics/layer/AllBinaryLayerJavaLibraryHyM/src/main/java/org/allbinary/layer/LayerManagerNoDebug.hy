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
(import org.allbinary.layer.LayerManagerLoggingBase [LayerManagerLoggingBase])
(defclass [java_inherited_overloads] LayerManagerNoDebug [LayerManagerLoggingBase]
  (setv #^ LayerManagerNoDebug instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return LayerManagerNoDebug.instance)))

(defn _LayerManagerNoDebug_instance []
  (return (LayerManagerNoDebug)))

(lazy_static LayerManagerNoDebug "instance" _LayerManagerNoDebug_instance)

