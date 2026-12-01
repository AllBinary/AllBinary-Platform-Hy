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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TransformInfosData []
  (setv #^ TransformInfosData instance None)
  (defn _init_fields [self]
    (setv self.NAME "TRANSFORM_INFOS_NAME")
    (setv self.GROUP "TRANSFORM_INFOS_GROUP")
    (setv self.ALL "TRANSFORM_INFOS_ALL")
    (setv self.PREVIEW "TRANSFORM_INFOS_PREVIEW")
    (setv self.SMALL_PREVIEW "TRANSFORM_INFOS_SMALL_PREVIEW")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return TransformInfosData.instance)))

(defn _TransformInfosData_instance []
  (return (TransformInfosData)))

(lazy_static TransformInfosData "instance" _TransformInfosData_instance)

