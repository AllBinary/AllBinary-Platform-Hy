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
; package org.allbinary.logic.visual.transform.template.customizer.bodies
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BodyData []
  (setv #^ BodyData instance None)
  (defn _init_fields [self]
    (setv self.NAME "BODY_NAME")
    (setv self.VIEWNAMEKEY "Body")
    (setv self.MIN 0)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BodyData.instance)))

(defn _BodyData_instance []
  (return (BodyData)))

(lazy_static BodyData "instance" _BodyData_instance)

