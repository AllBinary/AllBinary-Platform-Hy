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
; package org.allbinary.business.user.modules.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass UserConfigurationData []
  (setv #^ str NAME "USER_CONFIGURATION_NAME")
  (setv #^ str UNCRYPTED_EXTENSION None)
  (setv #^ str ENCRYPTED_EXTENSION None)
  (defn __init__ [self]
    None))

; from org.allbinary.logic.io.file.CommonDataFileStrings import CommonDataFileStrings
(defn _UserConfigurationData_UNCRYPTED_EXTENSION []
  (import org.allbinary.logic.io.file.CommonDataFileStrings [CommonDataFileStrings])
  (return (. (CommonDataFileStrings.getInstance) UNCRYPTED_EXTENSION)))

(lazy_static UserConfigurationData "UNCRYPTED_EXTENSION" _UserConfigurationData_UNCRYPTED_EXTENSION)
(defn _UserConfigurationData_ENCRYPTED_EXTENSION []
  (import org.allbinary.logic.io.file.CommonDataFileStrings [CommonDataFileStrings])
  (return (. (CommonDataFileStrings.getInstance) ENCRYPTED_EXTENSION)))

(lazy_static UserConfigurationData "ENCRYPTED_EXTENSION" _UserConfigurationData_ENCRYPTED_EXTENSION)

