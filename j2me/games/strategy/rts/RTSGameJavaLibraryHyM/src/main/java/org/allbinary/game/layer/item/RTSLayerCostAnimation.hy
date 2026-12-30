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
; package org.allbinary.game.layer.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.rts.technology.event.TechEventListenerInterface [TechEventListenerInterface])
(import org.allbinary.animation.Animation [Animation])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(defclass [java_inherited_overloads] RTSLayerCostAnimation [#* (java_bases Animation TechEventListenerInterface UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "primitiveLongUtil" None))
    (. (vars self) (setdefault "DOLLAR" None))
    (. (vars self) (setdefault "image" None))
    (. (vars self) (setdefault "layerInterfaceFactoryInterface" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "costString" None))
    (. (vars self) (setdefault "len_" 0))
    (. (vars self) (setdefault "adjustedCostX" 0))
    (. (vars self) (setdefault "fontHeight" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.math.PrimitiveLongUtil [PrimitiveLongUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 10000))
    (setv self.DOLLAR "$")
    (when (not-in "image" (vars self))
      (setv self.image None))
    (when (not-in "layerInterfaceFactoryInterface" (vars self))
      (setv self.layerInterfaceFactoryInterface None))
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (setv self.costString (. (NullUtil.getInstance) NULL_CHAR_ARRAY))
    (when (not-in "len_" (vars self))
      (setv self.len_ 0))
    (when (not-in "adjustedCostX" (vars self))
      (setv self.adjustedCostX 0))
    (setv self.fontHeight 0)
    None)
  (defn __init__ [self #^ Image image #^ CostLayerInterfaceFactoryInterface layerInterfaceFactoryInterface]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.game.layer.CostLayerInterfaceFactoryInterface [CostLayerInterfaceFactoryInterface])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.image image)
    (setv self.layerInterfaceFactoryInterface layerInterfaceFactoryInterface)
    (self.update)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.fontHeight (font.getHeight))
    (setv self.adjustedCostX (font.stringWidth self.DOLLAR))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn onEvent [self #^ AllBinaryEventObject event]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onTechEvent [self #^ AllBinaryEventObject event]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (try
      (self.update)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "onTechEvent" e)))
    None)
  (defn update [self]
    (setv self.len_ 0)
    (setv self.costString (self.primitiveLongUtil.getCharArray (self.layerInterfaceFactoryInterface.getCost)))
    (setv self.len_ (self.primitiveLongUtil.getCurrentTotalDigits))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (java_super_call (super) "paintXY" graphics x y)
    (setv adjustedCostY (- (self.image.getHeight) self.fontHeight))
    (setv xa (if (and (<= (setx _jw (+ x 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (graphics.drawString self.DOLLAR xa (if (and (<= (setx _jw (+ y adjustedCostY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    (graphics.drawChars self.costString 0 self.len_ (if (and (<= (setx _jw (+ x self.adjustedCostX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y adjustedCostY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.game.layer.CostLayerInterfaceFactoryInterface import CostLayerInterfaceFactoryInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.math.PrimitiveLongUtil import PrimitiveLongUtil
; from org.allbinary.logic.util.event.EventStrings import EventStrings

