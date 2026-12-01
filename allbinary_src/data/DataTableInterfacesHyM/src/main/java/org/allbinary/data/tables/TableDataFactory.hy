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
; package org.allbinary.data.tables
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TableDataFactory []
  (setv #^ TableDataFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv self.INTEGER_MAX_VALUE_STRING (str 2147483647))
    (setv self.ZERO_STRING (. (CommonPhoneStrings.getInstance) ZERO))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return TableDataFactory.instance)))

; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
(defn _TableDataFactory_instance []
  (return (TableDataFactory)))

(lazy_static TableDataFactory "instance" _TableDataFactory_instance)

