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
; package org.allbinary.logic.visual.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MediaTypeData []
  (setv #^ MediaTypeData instance None)
  (defn _init_fields [self]
    (setv self.RESIZABLE_MEDIA "RESIZABLE_MEDIA")
    (setv self.NOT_RESIZABLE_MEDIA "NOT_RESIZABLE_MEDIA")
    None)
  (defn [staticmethod] getInstance []
    (return MediaTypeData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _MediaTypeData_instance []
  (return (MediaTypeData)))

(lazy_static MediaTypeData "instance" _MediaTypeData_instance)

