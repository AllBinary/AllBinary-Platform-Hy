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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.ItemPaintableFactory [ItemPaintableFactory])
(defclass [java_inherited_overloads] PreGameLockableFormPaintableFactory [ItemPaintableFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockedIndex" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "lockedIndex" (vars self))
      (setv self.lockedIndex 0))
    None)
  (defn __init__ [self #^ int lockedIndex]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.lockedIndex lockedIndex)
    None)
  (defn getInstanceItemPaintable [self #^ PaintableForm paintableForm]
    (import org.allbinary.game.displayable.canvas.PreGameLockablePaintable [PreGameLockablePaintable])
    (import org.allbinary.graphics.form.ItemPaintable [ItemPaintable])
    (import org.allbinary.graphics.form.PaintableForm [PaintableForm])
    (import org.allbinary.graphics.form.ScrollCurrentSelectionForm [ScrollCurrentSelectionForm])
    (return (PreGameLockablePaintable paintableForm self.lockedIndex))))

; from org.allbinary.graphics.form.ItemPaintable import ItemPaintable
; from org.allbinary.graphics.form.PaintableForm import PaintableForm
; from org.allbinary.graphics.form.ScrollCurrentSelectionForm import ScrollCurrentSelectionForm

