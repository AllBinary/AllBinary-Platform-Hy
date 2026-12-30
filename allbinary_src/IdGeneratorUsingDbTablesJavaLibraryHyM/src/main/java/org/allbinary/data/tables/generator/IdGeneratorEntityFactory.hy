; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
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
; package org.allbinary.data.tables.generator
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass IdGeneratorEntityFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.data.tables.generator.IdGeneratorEntity [IdGeneratorEntity])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (return (IdGeneratorEntity))
      (except [e Exception]
        (setv logUtil (LogUtil.getInstance))
        (setv commonStrings (CommonStrings.getInstance))
        (logUtil.put commonStrings.EXCEPTION "ServerLicenseRequestEntityFactory" commonStrings.GET_INSTANCE e)
        (return None)))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

