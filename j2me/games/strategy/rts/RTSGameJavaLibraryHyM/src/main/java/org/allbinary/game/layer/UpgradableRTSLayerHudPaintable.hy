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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
(defclass [java_inherited_overloads] UpgradableRTSLayerHudPaintable [SelectionHudPaintable]
  (setv #^ UpgradableRTSLayerHudPaintable instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "PERCENT" None))
    (. (vars self) (setdefault "rtsLayer" None))
    (. (vars self) (setdefault "costY" 0))
    (. (vars self) (setdefault "costY1" 0))
    (. (vars self) (setdefault "percentCompleteX2" 0))
    (. (vars self) (setdefault "rtsLayerCompositePaintableLateInit" None))
    (. (vars self) (setdefault "charHeight" 0))
    (. (vars self) (setdefault "charWidth" 0))
    (. (vars self) (setdefault "percentComplete" 0))
    (. (vars self) (setdefault "percentCompleteX" 0))
    (. (vars self) (setdefault "percentCompleteArray" None))
    (. (vars self) (setdefault "currentTotalDigits" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.logic.java.character.CharArrayFactory [CharArrayFactory])
    (setv self.PERCENT "%")
    (setv self.rtsLayer (CollidableDestroyableDamageableLayer.getNullInstance))
    (when (not-in "costY" (vars self))
      (setv self.costY 0))
    (when (not-in "costY1" (vars self))
      (setv self.costY1 0))
    (when (not-in "percentCompleteX2" (vars self))
      (setv self.percentCompleteX2 0))
    (when (not-in "rtsLayerCompositePaintableLateInit" (vars self))
      (setv self.rtsLayerCompositePaintableLateInit None))
    (when (not-in "charHeight" (vars self))
      (setv self.charHeight 0))
    (when (not-in "charWidth" (vars self))
      (setv self.charWidth 0))
    (when (not-in "percentComplete" (vars self))
      (setv self.percentComplete 0))
    (when (not-in "percentCompleteX" (vars self))
      (setv self.percentCompleteX 0))
    (setv self.percentCompleteArray (. (CharArrayFactory.getInstance) (getZeroCharArray)))
    (when (not-in "currentTotalDigits" (vars self))
      (setv self.currentTotalDigits 0))
    None)
  (defn [staticmethod] getInstance []
    (return UpgradableRTSLayerHudPaintable.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (java_super_call (super) "updateMeasurement" graphics)
    (setv font (graphics.getFont))
    (setv self.charHeight (font.getHeight))
    (setv self.charWidth (MyFontProcessor.defaultCharWidth font))
    None)
  (defn update [self]
    (import org.allbinary.game.layer.RTSLayerCompositePaintable [RTSLayerCompositePaintable])
    (import org.allbinary.game.layer.UpgradableWideRTSLayerPaintable [UpgradableWideRTSLayerPaintable])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.input.motion.button.CommonButtons [CommonButtons])
    (java_super_call (super) "update")
    (setv commonButtons (CommonButtons.getInstance))
    (setv self.costY (if (and (<= (setx _jw (+ self.y commonButtons.STANDARD_BUTTON_SIZE)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.costY1 (if (and (<= (setx _jw (- (+ self.y commonButtons.STANDARD_BUTTON_SIZE) self.charHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.percentCompleteX2 (if (and (<= (setx _jw (- (+ self.imageX commonButtons.STANDARD_BUTTON_SIZE) self.charWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (if (> (displayInfoSingleton.getLastWidth) 320)
      (setv self.rtsLayerCompositePaintableLateInit (UpgradableWideRTSLayerPaintable self))
      (setv self.rtsLayerCompositePaintableLateInit (RTSLayerCompositePaintable self)))
    None)
  (defn updateSelectionInfo [self]
    (setv rtsLayer (self.getRtsLayer))
    (self.rtsLayerCompositePaintableLateInit.update rtsLayer)
    (self.setAnimationInterface (rtsLayer.getVerticleBuildAnimationInterface))
    (self.setName (rtsLayer.getName))
    None)
  (defn updateInfo [self]
    (setv rtsLayer (self.getRtsLayer))
    (setv self.percentComplete (rtsLayer.getPercentComplete))
    (cond
      (< self.percentComplete 10)
        (setv self.percentCompleteX 32)
      (< self.percentComplete 100)
        (setv self.percentCompleteX 24)
      True
        (setv self.percentCompleteX 16))
    (setv self.percentCompleteArray (. (self.getPrimitiveLongUtil) (getCharArray self.percentComplete)))
    (setv self.currentTotalDigits (. (self.getPrimitiveLongUtil) (getCurrentTotalDigits)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paint" graphics)
    (self.rtsLayerCompositePaintableLateInit.paint graphics)
    (graphics.drawChars self.percentCompleteArray 0 self.currentTotalDigits (if (and (<= (setx _jw (+ self.imageX self.percentCompleteX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.costY 0)
    (graphics.drawString self.PERCENT self.percentCompleteX2 self.costY 0)
    (. (self.getAnimationInterface) (paintXY graphics self.imageX self.y))
    None)
  (defn setRtsLayer [self #^ RTSLayer rtsLayer]
    (setv self.rtsLayer rtsLayer)
    None)
  (defn getRtsLayer [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (return self.rtsLayer)))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.logic.java.character.CharArrayFactory import CharArrayFactory
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.input.motion.button.CommonButtons import CommonButtons
(defn _UpgradableRTSLayerHudPaintable_instance []
  (return (UpgradableRTSLayerHudPaintable)))

(lazy_static UpgradableRTSLayerHudPaintable "instance" _UpgradableRTSLayerHudPaintable_instance)

