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
; package org.allbinary.logic.util.visitor
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.visitor.VisitorInterface [VisitorInterface])
(defclass Visitor [VisitorInterface]
  (setv #^ Visitor instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.nullUtil (NullUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn visit [self anyType]
    (return self.nullUtil.NULL_OBJECT))
  (defn [staticmethod] getInstance []
    (return Visitor.instance)))

; from org.allbinary.logic.NullUtil import NullUtil
(defn _Visitor_instance []
  (return (Visitor)))

(lazy_static Visitor "instance" _Visitor_instance)

