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
(import org.allbinary.graphics.form.ItemIndexPaintable [ItemIndexPaintable])
(defclass [java_inherited_overloads] MultipleScrollSelectionFormHorizontalPaintable [ItemIndexPaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "multipleScrollSelectionForm" None))
    None)
  (defn _init_fields [self]
    (when (not-in "multipleScrollSelectionForm" (vars self))
      (setv self.multipleScrollSelectionForm None))
    None)
  (defn __init__ [self #^ MultipleScrollSelectionHorizontalForm multipleScrollSelectionForm]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.multipleScrollSelectionForm multipleScrollSelectionForm)
    None)
  (defn paint [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int dx #^ int dy]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (self.multipleScrollSelectionForm.paintHorizontal graphics index item dx dy))))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem

