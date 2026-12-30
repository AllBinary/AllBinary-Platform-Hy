; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import admin.taghelpers.ModifyTableInterface [ModifyTableInterface])
(defclass ModifyTable [ModifyTableInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import tags.TagStrings [TagStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.tagStrings (TagStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn insert [self]
    (raise (RuntimeError)))
  (defn delete [self]
    (raise (RuntimeError)))
  (defn update [self]
    (raise (RuntimeError))))

; from org.allbinary.string.CommonStrings import CommonStrings
; from tags.TagStrings import TagStrings

