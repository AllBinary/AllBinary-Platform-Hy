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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.ScrollCurrentSelectionForm [ScrollCurrentSelectionForm])
(defclass [java_inherited_overloads] PreGameScrollSelectionForm [ScrollCurrentSelectionForm]
  (defn __init__ [self #^ str title #^ (get list ABCustomItem) items #^ ItemPaintableFactory formPaintableFactory #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.ItemPaintableFactory [ItemPaintableFactory])
    (. (super) (__init__ title items formPaintableFactory 0 3 False backgroundBasicColor foregroundBasicColor))
    None)
  (defn init [self #^ Rectangle rectangle]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (java_super_call (super) "init" rectangle (. (FormTypeFactory.getInstance) TEMP_HORIZONTAL_FORM))
    None))

; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.form.FormTypeFactory import FormTypeFactory
; from org.allbinary.graphics.form.ItemPaintableFactory import ItemPaintableFactory

