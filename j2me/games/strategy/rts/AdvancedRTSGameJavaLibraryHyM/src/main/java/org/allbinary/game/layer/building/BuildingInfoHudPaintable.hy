; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer.building
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.ag.layer.hud.basic.NumberStringHud [NumberStringHud])
(import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
(defclass [java_inherited_overloads] BuildingInfoHudPaintable [SelectionHudPaintable]
  (setv #^ BuildingInfoHudPaintable instance None)
  (defclass [java_inherited_overloads] BuildingNumberHud [NumberStringHud]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "baseTextX" 0))
      (. (vars self) (setdefault "baseY" 0))
      (. (vars self) (setdefault "row" 0))
      (. (vars self) (setdefault "prefixLength" 0))
      (. (vars self) (setdefault "positionBeforeMeasurement" False))
      None)
    (defn _init_fields [self]
      (when (not-in "baseTextX" (vars self))
        (setv self.baseTextX 0))
      (when (not-in "baseY" (vars self))
        (setv self.baseY 0))
      (when (not-in "row" (vars self))
        (setv self.row 0))
      (when (not-in "prefixLength" (vars self))
        (setv self.prefixLength 0))
      (when (not-in "positionBeforeMeasurement" (vars self))
        (setv self.positionBeforeMeasurement False))
      None)
    (defn __init__ [self #^ str label #^ int maximum #^ BasicHudFactory basicHudFactory #^ BasicColor basicColor #^ int baseTextX #^ int baseY #^ int row #^ int prefixLength #^ bool positionBeforeMeasurement]
      (__class__._java_defaults self)
      (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
      (import org.allbinary.graphics.color.BasicColor [BasicColor])
      (. (super) (__init__ label maximum basicHudFactory.ABSOLUTE basicHudFactory.HORIZONTAL 0 basicColor))
      (__class__._init_fields self)
      (setv self.baseTextX baseTextX)
      (setv self.baseY baseY)
      (setv self.row row)
      (setv self.prefixLength prefixLength)
      (setv self.positionBeforeMeasurement positionBeforeMeasurement)
      None)
    (defn updateMeasurement [self #^ Graphics graphics]
      (import javax.microedition.lcdui.Font [Font])
      (import javax.microedition.lcdui.Graphics [Graphics])
      (when (not self.positionBeforeMeasurement)
        (java_super_call (super) "updateMeasurement" graphics))
      (setv font (graphics.getFont))
      (setv self.updateMaxWidth (+ self.baseTextX (* self.prefixLength (font.getHeight))))
      (setv self.updateMaxHeight (+ self.baseY (* self.row (font.getHeight))))
      (when self.positionBeforeMeasurement
        (java_super_call (super) "updateMeasurement" graphics))
      None))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "HEALTH" None))
    (. (vars self) (setdefault "productivityHud" None))
    (. (vars self) (setdefault "efficiencyHud" None))
    (. (vars self) (setdefault "healthHud" None))
    (. (vars self) (setdefault "maxHealthHud" None))
    (. (vars self) (setdefault "rtsLayer" None))
    (. (vars self) (setdefault "currentHealth" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.HEALTH "Health:")
    (when (not-in "productivityHud" (vars self))
      (setv self.productivityHud None))
    (when (not-in "efficiencyHud" (vars self))
      (setv self.efficiencyHud None))
    (when (not-in "healthHud" (vars self))
      (setv self.healthHud None))
    (when (not-in "maxHealthHud" (vars self))
      (setv self.maxHealthHud None))
    (setv self.rtsLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
    (setv self.currentHealth 0)
    None)
  (defn [staticmethod] getInstance []
    (return BuildingInfoHudPaintable.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory [NumberStringHudFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv numberStringHudFactory (NumberStringHudFactory.getInstance))
    (setv productivityHud numberStringHudFactory.NULL_NUMBER_STRING_HUD)
    (setv efficiencyHud numberStringHudFactory.NULL_NUMBER_STRING_HUD)
    (setv healthHud numberStringHudFactory.NULL_NUMBER_STRING_HUD)
    (setv maxHealthHud numberStringHudFactory.NULL_NUMBER_STRING_HUD)
    (try
      (setv basicHudFactory (BasicHudFactory.getInstance))
      (setv basicColor (self.getBasicColorP))
      (setv textX self.textX)
      (setv y self.y)
      (setv productivityHud (BuildingInfoHudPaintable.BuildingNumberHud "Productivity:" 999 basicHudFactory basicColor textX y 1 0 True))
      (setv efficiencyHud (BuildingInfoHudPaintable.BuildingNumberHud "Efficiency:" 999 basicHudFactory basicColor textX y 2 0 False))
      (setv healthHud (BuildingInfoHudPaintable.BuildingNumberHud self.HEALTH 99999 basicHudFactory basicColor textX y 3 0 True))
      (setv maxHealthHud (BuildingInfoHudPaintable.BuildingNumberHud "/ " 99999 basicHudFactory basicColor textX y 3 (if (and (<= (setx _jw (+ (len self.HEALTH) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) False))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    (setv self.productivityHud productivityHud)
    (setv self.efficiencyHud efficiencyHud)
    (setv self.healthHud healthHud)
    (setv self.maxHealthHud maxHealthHud)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (setv font (graphics.getFont))
    (setv totalLength (+ (len self.HEALTH) (. (MathUtil.getInstance) (getTotalDigits self.currentHealth))))
    (self.maxHealthHud.setX (+ self.textX (MyFontProcessor.defaultStringWidth font totalLength)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (java_super_call (super) "setBasicColorP" basicColor)
    (self.productivityHud.setBasicColorP basicColor)
    (self.efficiencyHud.setBasicColorP basicColor)
    (self.healthHud.setBasicColorP basicColor)
    (self.maxHealthHud.setBasicColorP basicColor)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paint" graphics)
    (self.myFontProcessor.process graphics)
    (self.productivityHud.paint graphics)
    (self.efficiencyHud.paint graphics)
    (self.healthHud.paint graphics)
    (self.maxHealthHud.paint graphics)
    (. (self.getAnimationInterface) (paintXY graphics self.imageX self.y))
    None)
  (defn updateSelectionInfo [self]
    (setv buildingLayer self.rtsLayer)
    (self.setName (buildingLayer.getName))
    (self.setAnimationInterface (buildingLayer.getVerticleBuildAnimationInterface))
    (self.productivityHud.set (buildingLayer.getProductivity))
    (self.efficiencyHud.set (java_divide (buildingLayer.getEfficiency) 100))
    (setv self.currentHealth (. (buildingLayer.getHealthInterface) (getHealth)))
    (self.healthHud.set self.currentHealth)
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (self.maxHealthHud.set (. (buildingLayer.getHealthInterface) (getMaxHealth)))
    None)
  (defn setRtsLayer [self #^ PathFindingLayerInterface rtsLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (setv self.rtsLayer rtsLayer)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory import NumberStringHudFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.game.graphics.hud.BasicHudFactory import BasicHudFactory
; from org.allbinary.game.layer.NullPathFindingLayer import NullPathFindingLayer
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.logic.math.MathUtil import MathUtil
(defn _BuildingInfoHudPaintable_instance []
  (return (BuildingInfoHudPaintable)))

(lazy_static BuildingInfoHudPaintable "instance" _BuildingInfoHudPaintable_instance)

