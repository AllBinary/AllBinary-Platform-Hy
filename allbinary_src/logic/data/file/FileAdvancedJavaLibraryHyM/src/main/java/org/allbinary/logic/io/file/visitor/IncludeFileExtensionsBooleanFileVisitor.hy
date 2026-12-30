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
; package org.allbinary.logic.io.file.visitor
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.io.file.visitor.BooleanFileVisitor [BooleanFileVisitor])
(defclass [java_inherited_overloads] IncludeFileExtensionsBooleanFileVisitor [BooleanFileVisitor]
  (defn __init__ [self #^ BasicArrayList filterStringBasicArrayList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ filterStringBasicArrayList))
    None)
  (defn visit_j1 [self #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (when (= (. (self.getFilterStringBasicArrayList) (size)) 0)
      (return False))
    (return (java_super_call (super) "visit" file)))
  (defn visit_j2 [self #^ AbFile file #^ str fileNameString]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (setv fileNameAndExtension (file.getPath))
    (when (> (len fileNameAndExtension) (len fileNameString))
      (setv startIndex (if (and (<= (setx _jw (- (len fileNameAndExtension) (len fileNameString))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv fileName (java_substring fileNameAndExtension startIndex))
      (when (= (java_compare_to fileName fileNameString) 0)
        (return True)))
    (return False))
  (defn visit [self #* args]
    (setv implementation (__class__.__dict__.get (+ "visit_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (visit #* args)))))

; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.util.BasicArrayList import BasicArrayList

