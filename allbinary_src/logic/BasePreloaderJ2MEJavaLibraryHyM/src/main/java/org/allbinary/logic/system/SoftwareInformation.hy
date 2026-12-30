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
; package org.allbinary.logic.system
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass SoftwareInformation []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "shortName" (vars self))
      (setv self.shortName None))
    (when (not-in "version" (vars self))
      (setv self.version None))
    None)
  (defn __init__ [self #^ str name #^ str version #^ str shortName]
    (import org.allbinary.KotlinUtil [KotlinUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.version version)
    (setv self.shortName (str (. (StringMaker) (append shortName) (append (KotlinUtil.getShortName)))))
    None)
  (defn getName [self]
    (return self.name))
  (defn getVersion [self]
    (return self.version))
  (defn toShortString [self]
    (return self.shortName))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv NAME "Name: ")
    (setv VERSION "Version: ")
    (setv stringBuffer (StringMaker))
    (stringBuffer.append NAME)
    (stringBuffer.append (self.getName))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append VERSION)
    (stringBuffer.append (self.getVersion))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.KotlinUtil import KotlinUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

