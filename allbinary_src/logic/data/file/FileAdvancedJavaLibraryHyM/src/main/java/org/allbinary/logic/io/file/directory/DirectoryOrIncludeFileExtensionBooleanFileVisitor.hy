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
; package org.allbinary.logic.io.file.directory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor [IncludeFileExtensionsBooleanFileVisitor])
(defclass [java_inherited_overloads] DirectoryOrIncludeFileExtensionBooleanFileVisitor [IncludeFileExtensionsBooleanFileVisitor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "includesString" None))
    None)
  (defn _init_fields [self]
    (when (not-in "includesString" (vars self))
      (setv self.includesString None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args))
    None)
  (defn _constructor1 [self #^ BasicArrayList filterStringBasicArrayList]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ filterStringBasicArrayList))
    (__class__._init_fields self)
    (setv self.includesString None)
    None)
  (defn _constructor2 [self #^ BasicArrayList filterStringBasicArrayList #^ str includesString]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ filterStringBasicArrayList))
    (__class__._init_fields self)
    (setv self.includesString includesString)
    None)
  (defn visit [self #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (when (java_predicate file "isDirectory")
      (return True))
    (if (or (is self.includesString None) (>= (. (file.getAbsolutePath) (find self.includesString)) 0))
      (return (java_super_call (super) "visit" file))
      (return False))
    None))

; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.util.BasicArrayList import BasicArrayList

