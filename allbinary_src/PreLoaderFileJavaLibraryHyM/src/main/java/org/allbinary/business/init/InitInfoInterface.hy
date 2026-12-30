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
; package org.allbinary.business.init
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass InitInfoInterface []
  (defn isTesting [self]
    (raise (NotImplementedError)))
  (defn getTesting [self]
    (raise (NotImplementedError)))
  (defn getTestHtmlPath [self]
    (raise (NotImplementedError)))
  (defn getMainPath [self]
    (raise (NotImplementedError)))
  (defn setTesting [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTestHtmlPath [self #^ AbPath value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn setMainPath [self #^ AbPath value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn isTestingValid [self #^ str testing]
    (raise (NotImplementedError)))
  (defn isTestHtmlPathValid [self #^ AbPath value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn isMainPathValid [self #^ AbPath value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError))))

; from org.allbinary.logic.io.path.AbPath import AbPath

