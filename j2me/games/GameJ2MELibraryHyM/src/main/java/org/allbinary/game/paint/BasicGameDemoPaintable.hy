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
(import org.allbinary.graphics.paint.StatePaintable [StatePaintable])
(defclass [java_inherited_overloads] BasicGameDemoPaintable [StatePaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "mainDemoStatePaintable" None))
    (. (vars self) (setdefault "ownershipPaintable" None))
    (. (vars self) (setdefault "helpPaintableInterface" None))
    (. (vars self) (setdefault "currentStatePaintable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (when (not-in "mainDemoStatePaintable" (vars self))
      (setv self.mainDemoStatePaintable None))
    (when (not-in "ownershipPaintable" (vars self))
      (setv self.ownershipPaintable None))
    (when (not-in "helpPaintableInterface" (vars self))
      (setv self.helpPaintableInterface None))
    (setv self.currentStatePaintable (NullPaintable.getInstance))
    None)
  (defn __init__ [self #^ Paintable mainDemoStatePaintable #^ Paintable ownershipPaintable #^ Paintable helpPaintableInterface]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.mainDemoStatePaintable mainDemoStatePaintable)
    (self.setCurrentStatePaintable (NullPaintable.getInstance))
    (setv self.ownershipPaintable ownershipPaintable)
    (setv self.helpPaintableInterface helpPaintableInterface)
    None)
  (defn setState [self #^ int state]
    (cond
      (= state 0)
        (self.setCurrentStatePaintable (self.getMainDemoStatePaintable))
      (= state 1)
        (self.setCurrentStatePaintable self.helpPaintableInterface)
      True
        (self.setCurrentStatePaintable self.ownershipPaintable))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (. (self.getCurrentStatePaintable) (paint graphics))
    None)
  (defn getHelpPaintableInterface [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.helpPaintableInterface))
  (defn setCurrentStatePaintable [self #^ Paintable currentStatePaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.currentStatePaintable currentStatePaintable)
    None)
  (defn getCurrentStatePaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.currentStatePaintable))
  (defn getMainDemoStatePaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.mainDemoStatePaintable)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable

