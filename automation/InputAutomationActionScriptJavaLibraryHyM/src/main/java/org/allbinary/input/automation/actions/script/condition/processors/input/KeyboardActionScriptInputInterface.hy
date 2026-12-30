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
; package org.allbinary.input.automation.actions.script.condition.processors.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface [ProfileActionScriptInputInterface])
; Java interface
(defclass [java_inherited_overloads] KeyboardActionScriptInputInterface [ProfileActionScriptInputInterface]
  (defn getDelayBetweenKeys [self]
    (raise (NotImplementedError)))
  (defn getKeyArray [self]
    (raise (NotImplementedError)))
  (defn isPress [self]
    (raise (NotImplementedError)))
  (defn isRelease [self]
    (raise (NotImplementedError)))
  (defn isNormal [self]
    (raise (NotImplementedError)))
  (defn setPress [self #^ bool press]
    (raise (NotImplementedError)))
  (defn setRelease [self #^ bool release]
    (raise (NotImplementedError)))
  (defn setNormal [self]
    (raise (NotImplementedError)))
  (defn getText [self]
    (raise (NotImplementedError)))
  (defn setText [self #^ str text]
    (raise (NotImplementedError)))
  (defn log [self]
    (raise (NotImplementedError))))


