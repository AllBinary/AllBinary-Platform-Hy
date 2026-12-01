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
; package org.allbinary.util
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [lazy_static])
;ArkTs does not have this.  So this is for the ArkTs build.
(defclass EnumerationUtil []
  (setv #^ EnumerationUtil instance None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return EnumerationUtil.instance))
  (defn hasMoreElements [self enumeration]
    (import java.util.Enumeration [Enumeration])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (java_predicate enumeration "hasMoreElements")))
  (defn nextElement [self enumeration]
    (import java.util.Enumeration [Enumeration])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (enumeration.nextElement)))
  (defn getAsArray [self enumeration]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import java.util.Enumeration [Enumeration])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv basicArrayList (BasicArrayListD))
    (while (self.hasMoreElements enumeration)
      (basicArrayList.add (self.nextElement enumeration)))
    (return (basicArrayList.toArray))))

; from jsinterop.annotations.JsType import JsType
; from java.util.Enumeration import Enumeration
; from jsinterop.annotations.JsMethod import JsMethod
(defn _EnumerationUtil_instance []
  (return (EnumerationUtil)))

(lazy_static EnumerationUtil "instance" _EnumerationUtil_instance)

