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
; package org.allbinary.game.paint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.color.ColorChangeListener [ColorChangeListener])
(import org.allbinary.game.paint.BasicGameDemoPaintable [BasicGameDemoPaintable])
(defclass [java_inherited_overloads] GameScrollMenuPaintable [#* (java_bases BasicGameDemoPaintable ColorChangeListener)]
  (defn __init__ [self #^ Paintable mainDemoStatePaintable #^ Paintable ownershipPaintable #^ Paintable helpPaintableInterface #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.ColorChangeEventHandler [ColorChangeEventHandler])
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (. (super) (__init__ mainDemoStatePaintable ownershipPaintable helpPaintableInterface))
    (self.setColor basicColor)
    (. (ColorChangeEventHandler.getInstance) (addListenerInterface self))
    None)
  (defn setState [self #^ int state]
    (self.setCurrentStatePaintable (self.getMainDemoStatePaintable))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    None)
  (defn setColor [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.FormPaintable [FormPaintable])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.graphics.form.item.ABStringComponent [ABStringComponent])
    (import org.allbinary.graphics.form.item.ABTextItem [ABTextItem])
    (setv mainGameDemoStatePaintable (self.getMainDemoStatePaintable))
    (setv formPaintable (mainGameDemoStatePaintable.getMenuPaintableInterface))
    (setv scrollSelectionForm (formPaintable.getForm))
    (. (mainGameDemoStatePaintable.getOwnershipPaintableInterface) (setBasicColorP basicColor))
    (scrollSelectionForm.setButtonBasicColor basicColor)
    (setv item None)
    (setv stringComponent None)
    (for [index (range (if (and (<= (setx _jw (- (scrollSelectionForm.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv item (scrollSelectionForm.get index))
      (setv stringComponent (item.getLabelStringComponent))
      (when (is-not stringComponent None)
        (stringComponent.setForegroundBasicColor basicColor)))
    None))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.ColorChangeEventHandler import ColorChangeEventHandler
; from org.allbinary.graphics.form.FormPaintable import FormPaintable
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.graphics.form.item.ABStringComponent import ABStringComponent
; from org.allbinary.graphics.form.item.ABTextItem import ABTextItem
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject

