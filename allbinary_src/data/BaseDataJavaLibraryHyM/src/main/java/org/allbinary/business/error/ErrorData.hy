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
; package org.allbinary.business.error
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ErrorData []
  (setv #^ ErrorData instance None)
  (defn _init_fields [self]
    (setv self.NAME "ERROR_NAME")
    (setv self.TEXT "ERROR_TEXT")
    None)
  (defn [staticmethod] getInstance []
    (return ErrorData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _ErrorData_instance []
  (return (ErrorData)))

(lazy_static ErrorData "instance" _ErrorData_instance)

