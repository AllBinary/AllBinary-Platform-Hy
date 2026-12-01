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
; package org.allbinary.graphics.form.item.validation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.visitor.Visitor [Visitor])
(defclass [java_inherited_overloads] TextItemVisitor [Visitor]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn visit [self anyType]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (setv value anyType)
    (if (< (len value) 2)
      (return (. (BooleanFactory.getInstance) TRUE))
      (return (. (BooleanFactory.getInstance) FALSE)))
    None))

; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory

