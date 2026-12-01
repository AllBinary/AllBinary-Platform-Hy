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
; package org.allbinary.business.page
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PageData []
  (setv #^ PageData instance None)
  (defn _init_fields [self]
    (setv self.NAME "PAGE_NAME")
    None)
  (defn [staticmethod] getInstance []
    (return PageData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _PageData_instance []
  (return (PageData)))

(lazy_static PageData "instance" _PageData_instance)

