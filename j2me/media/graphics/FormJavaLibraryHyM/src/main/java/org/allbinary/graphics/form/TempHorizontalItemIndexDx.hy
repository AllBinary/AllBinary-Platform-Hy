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
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.ItemIndexDx [ItemIndexDx])
(defclass [java_inherited_overloads] TempHorizontalItemIndexDx [ItemIndexDx]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "scrollCurrentSelectionForm" None))
    None)
  (defn _init_fields [self]
    (when (not-in "scrollCurrentSelectionForm" (vars self))
      (setv self.scrollCurrentSelectionForm None))
    None)
  (defn __init__ [self #^ ScrollCurrentSelectionForm scrollCurrentSelectionForm]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.scrollCurrentSelectionForm scrollCurrentSelectionForm)
    None)
  (defn getDx [self #^ int index #^ ABCustomItem item #^ int dx #^ int dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (self.scrollCurrentSelectionForm.getXTempHorizontalForm index item dx dy))))

; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem

