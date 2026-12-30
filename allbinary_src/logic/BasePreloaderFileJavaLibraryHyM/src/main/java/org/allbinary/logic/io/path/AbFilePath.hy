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
; package org.allbinary.logic.io.path
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.io.path.AbPath [AbPath])
(defclass [java_inherited_overloads] AbFilePath [AbPath]
  (defn __init__ [self #^ str aPath]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.io.path.PathUtil [PathUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__ (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv pathData (AbPathData.getInstance))
    (setv abPathUtil (PathUtil.getInstance))
    (setv self.schema (self.getSchema aPath))
    (self.setName (pathData.getNameFromPath aPath))
    (self.setPath (abPathUtil.adjust (self.getPathFromPath (str (abPathUtil.removeNameFromPath aPath)))))
    None))

; from org.allbinary.logic.string.StringUtil import StringUtil

