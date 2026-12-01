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
; package org.allbinary.logic.java.anyType
(import __future__ [annotations])
(defclass MethodUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] viewAll [myClass lineBreak]
    (import org.allbinary.logic.java.anyType.ParamsUtil [ParamsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv method (myClass.getMethods))
    (stringBuffer.append "Methods: ")
    (stringBuffer.append lineBreak)
    (for [index (range 0 (len method))]
      (stringBuffer.append (. (get method index) (getReturnType) (getName)))
      (stringBuffer.append " ")
      (stringBuffer.append (. (get method index) (getName)))
      (stringBuffer.append "(")
      (ParamsUtil.viewParams (. (get method index) (getParameterTypes)))
      (stringBuffer.append ")")
      (stringBuffer.append lineBreak))
    (return (str stringBuffer))))

; from java.lang.reflect.Method import Method
; from org.allbinary.logic.string.StringMaker import StringMaker

