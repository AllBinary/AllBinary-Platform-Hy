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
; package org.allbinary.logic.communication.log.config.type
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LogConfigTypeFactory []
  (setv #^ LogConfigTypeFactory instance None)
  (defn _init_fields [self]
    (setv self.NO_DESCRIPTION "No Description")
    (setv self.OS (LogConfigType "Operating System" self.NO_DESCRIPTION))
    (setv self.FACTORYERROR (LogConfigType "Factory Error" self.NO_DESCRIPTION))
    (setv self.FILE (LogConfigType "File" self.NO_DESCRIPTION))
    (setv self.FILEERROR (LogConfigType "File Error" self.NO_DESCRIPTION))
    (setv self.IDLOGGING (LogConfigType "ID Logging" self.NO_DESCRIPTION))
    (setv self.REPLACE (LogConfigType "Replace" self.NO_DESCRIPTION))
    (setv self.REPLACE_INFO (LogConfigType "Replace Info" self.NO_DESCRIPTION))
    (setv self.REPLACEERROR (LogConfigType "Replace Error" self.NO_DESCRIPTION))
    None)
  (defn [staticmethod] getInstance []
    (return LogConfigTypeFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (LogConfigTypes.LOGGING.add self.OS)
    (LogConfigTypes.LOGGING.add self.FACTORYERROR)
    None))

(import org.allbinary.logic.communication.log.config.type.LogConfigType [LogConfigType])
(defn _LogConfigTypeFactory_instance []
  (return (LogConfigTypeFactory)))

(lazy_static LogConfigTypeFactory "instance" _LogConfigTypeFactory_instance)

