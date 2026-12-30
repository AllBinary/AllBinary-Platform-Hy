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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbeClientInformationData []
  (setv #^ AbeClientInformationData instance None)
  (defn _init_fields [self]
    (setv self.KEY "KEY")
    (setv self.NAME "NAME")
    (setv self.VERSION "VERSION")
    (setv self.SPECIALNAME "SPECIALNAME")
    (setv self.LICENSEID "LICENSEID")
    (setv self.LICENSE_TYPE "LICENSETYPE")
    (setv self.PREVIOUSLICENSEID "PREVIOUSLICENSEID")
    (setv self.OSNAME "OSNAME")
    (setv self.OSARCH "OSARCH")
    (setv self.OSVERSION "OSVERSION")
    (setv self.OS "OS")
    (setv self.HARDWARE "HARDWARE")
    (setv self.LICENSESERVERS "LICENSESERVERS")
    (setv self.NEWLICENSE "NEWLICENSE")
    (setv self.ISNEW "ISNEW")
    (setv self.SPECIAL "SPECIAL")
    None)
  (defn [staticmethod] getInstance []
    (return AbeClientInformationData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _AbeClientInformationData_instance []
  (return (AbeClientInformationData)))

(lazy_static AbeClientInformationData "instance" _AbeClientInformationData_instance)

