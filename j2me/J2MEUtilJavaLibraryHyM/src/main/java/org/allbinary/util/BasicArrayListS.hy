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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.util.BasicArrayList [BasicArrayList])
(defclass [java_inherited_overloads] BasicArrayListS [BasicArrayList]
  (defn __init__ [self size]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (. (super) (__init__ (. (NullUtil.getInstance) NULL_OBJECT_ARRAY)))
    (when (< size 0)
      (raise (ValueError (str (. (StringMaker) (append "Init Size Exception: ") (appendint size))))))
    (setv self.objectArray (* [None] size))
    None))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from jsinterop.annotations.JsConstructor import JsConstructor

