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
; package org.allbinary.direction
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass Direction []
  (setv #^ (get list Direction) directionArray (* [None] 13))
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "otherName" (vars self))
      (setv self.otherName None))
    (when (not-in "value" (vars self))
      (setv self.value 0))
    (when (not-in "frameFactor" (vars self))
      (setv self.frameFactor 0))
    None)
  (defn __init__ [self #^ str name #^ str otherName #^ int value #^ int frameFactor]
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.otherName otherName)
    (setv self.value value)
    (setv self.frameFactor frameFactor)
    (setv (get Direction.directionArray value) self)
    None)
  (defn [staticmethod] getInstance [#^ int direction]
    (return (get Direction.directionArray direction)))
  (defn getValue [self]
    (return self.value))
  (defn getFrameFactor [self]
    (return self.frameFactor))
  (defn getOtherName [self]
    (return self.otherName))
  (defn getName [self]
    (return self.name))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Direction: ")
    (stringBuffer.append (self.getName))
    (stringBuffer.append " Or: ")
    (stringBuffer.append (self.getOtherName))
    (stringBuffer.append " Value: ")
    (stringBuffer.appendint self.value)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker

