; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
(defclass [java_inherited_overloads] RTSLayerHudPaintable [#* (java_bases SelectionHudPaintable UpdateMyFontInterface)]
  (setv #^ RTSLayerHudPaintable instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "weaponProperties" None))
    (. (vars self) (setdefault "rtsLayer" None))
    (. (vars self) (setdefault "costY" 0))
    (. (vars self) (setdefault "costY1" 0))
    (. (vars self) (setdefault "fontHeight" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv self.weaponProperties (. (StringUtil.getInstance) (getArrayInstance)))
    (setv self.rtsLayer (CollidableDestroyableDamageableLayer.getNullInstance))
    (when (not-in "costY" (vars self))
      (setv self.costY 0))
    (when (not-in "costY1" (vars self))
      (setv self.costY1 0))
    (when (not-in "fontHeight" (vars self))
      (setv self.fontHeight 0))
    None)
  (defn [staticmethod] getInstance []
    (return RTSLayerHudPaintable.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (java_super_call (super) "updateMeasurement" graphics)
    (setv font (graphics.getFont))
    (setv self.fontHeight (font.getHeight))
    (setv self.costY1 (if (and (<= (setx _jw (+ self.y (* (+ (len self.weaponProperties) 1) self.fontHeight))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (if (not (java_predicate AndroidUtil "isAndroid"))
      (setv self.costY self.costY1)
      (setv self.costY (if (and (<= (setx _jw (+ self.y (* (+ (len self.weaponProperties) 2) self.fontHeight))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn updateSelectionInfo [self]
    (import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
    (self.setName (. (self.getRtsLayer) (getName)))
    (setv partInterface (get (. (self.getRtsLayer) (getPartInterfaceArray)) 0))
    (setv self.weaponProperties (. (partInterface.getWeaponProperties) (toStringArray)))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paint" graphics)
    (setv size (len self.weaponProperties))
    (for [index (range 0 size)]
      (graphics.drawString (get self.weaponProperties index) self.textX (if (and (<= (setx _jw (+ self.y (* (+ index 1) self.fontHeight))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0))
    None)
  (defn setRtsLayer [self #^ RTSLayer rtsLayer]
    (setv self.rtsLayer rtsLayer)
    None)
  (defn getRtsLayer [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (return self.rtsLayer)))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.game.part.weapon.BasicWeaponPart import BasicWeaponPart
(defn _RTSLayerHudPaintable_instance []
  (return (RTSLayerHudPaintable)))

(lazy_static RTSLayerHudPaintable "instance" _RTSLayerHudPaintable_instance)

