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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] RTSLayerCompositePaintable [Paintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "upgradeCost" None))
    (. (vars self) (setdefault "downGradeCost" None))
    (. (vars self) (setdefault "UPGRADE" None))
    (. (vars self) (setdefault "DOWNGRADE" None))
    (. (vars self) (setdefault "upgradableRTSLayerHudPaintable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.upgradeCost (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.downGradeCost (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.UPGRADE "Up: $")
    (setv self.DOWNGRADE "Down: $-")
    (when (not-in "upgradableRTSLayerHudPaintable" (vars self))
      (setv self.upgradableRTSLayerHudPaintable None))
    None)
  (defn __init__ [self #^ UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.upgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable)
    None)
  (defn update [self #^ RTSLayer rtsLayer]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (if (java_predicate rtsLayer "isUpgradeable")
      (self.setUpgradeCost (str (. (StringMaker) (append self.UPGRADE) (appendint (int (rtsLayer.getUpgradeCost))))))
      (self.setUpgradeCost (. (StringUtil.getInstance) EMPTY_STRING)))
    (if (java_predicate rtsLayer "isDowngradeable")
      (self.setDownGradeCost (str (. (StringMaker) (append self.DOWNGRADE) (appendint (int (rtsLayer.getDowngradeCost))))))
      (self.setDownGradeCost (. (StringUtil.getInstance) EMPTY_STRING)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.drawString (self.getDownGradeCost) self.upgradableRTSLayerHudPaintable.textX self.upgradableRTSLayerHudPaintable.costY1 0)
    (graphics.drawString (self.getUpgradeCost) self.upgradableRTSLayerHudPaintable.textX self.upgradableRTSLayerHudPaintable.costY 0)
    None)
  (defn setUpgradeCost [self #^ str upgradeCost]
    (setv self.upgradeCost upgradeCost)
    None)
  (defn getUpgradeCost [self]
    (return self.upgradeCost))
  (defn setDownGradeCost [self #^ str downGradeCost]
    (setv self.downGradeCost downGradeCost)
    None)
  (defn getDownGradeCost [self]
    (return self.downGradeCost)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringMaker import StringMaker

