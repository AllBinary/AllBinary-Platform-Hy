; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.persistance
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PlatformRecordIdUtil []
  (setv #^ PlatformRecordIdUtil instance None)
  (defn _init_fields [self]
    (setv self.PLATFORM_SHORT_NAME "HTML")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PlatformRecordIdUtil.instance))
  (defn getRecordId [self #^ AbeClientInformationInterface abeClientInformation #^ str baseRecordId]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (return (str (. (StringMaker) (append (abeClientInformation.toShortString)) (append (. (CommonSeps.getInstance) UNDERSCORE)) (append self.PLATFORM_SHORT_NAME) (append baseRecordId))))))

; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
(defn _PlatformRecordIdUtil_instance []
  (return (PlatformRecordIdUtil)))

(lazy_static PlatformRecordIdUtil "instance" _PlatformRecordIdUtil_instance)

