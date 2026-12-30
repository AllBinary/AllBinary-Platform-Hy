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
; package org.allbinary.logic.system.os
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass OperatingSystemInterface []
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn getVersion [self]
    (raise (NotImplementedError)))
  (defn getArch [self]
    (raise (NotImplementedError)))
  (defn getCharacterSet [self]
    (import org.allbinary.logic.java.character.CharacterSet [CharacterSet])
    (raise (NotImplementedError)))
  (defn isOverScan [self]
    (raise (NotImplementedError)))
  (defn getOverScanXPercent [self]
    (raise (NotImplementedError)))
  (defn getOverScanYPercent [self]
    (raise (NotImplementedError)))
  (defn isScalable [self]
    (raise (NotImplementedError)))
  (defn isAutoHide [self]
    (raise (NotImplementedError)))
  (defn toString [self]
    (raise (NotImplementedError)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.java.character.CharacterSet import CharacterSet

