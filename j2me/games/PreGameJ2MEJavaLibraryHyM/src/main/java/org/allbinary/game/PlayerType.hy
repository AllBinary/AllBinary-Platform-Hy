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
; package org.allbinary.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass PlayerType []
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (not-in "id" (vars self))
      (setv self.id 0))
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self #^ str name #^ int value]
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.id value)
    None)
  (defn getId [self]
    (return self.id))
  (defn getName [self]
    (return self.name))
  (defn toString [self]
    (return (self.getName)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringUtil import StringUtil

