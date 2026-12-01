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
(import org.allbinary.game.layer.RTSLayerCompositePaintable [RTSLayerCompositePaintable])
(defclass [java_inherited_overloads] UpgradableWideRTSLayerPaintable [RTSLayerCompositePaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "cost" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.cost (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self upgradableRTSLayerHudPaintable]
    (__class__._java_defaults self)
    (. (super) (__init__ upgradableRTSLayerHudPaintable))
    (__class__._init_fields self)
    None)
  (defn update [self rtsLayer]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (java_super_call (super) "update" rtsLayer)
    (self.setCost (str (. (StringMaker) (append (self.getUpgradeCost)) (append (. (CommonSeps.getInstance) SPACE)) (append (self.getDownGradeCost)))))
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.drawString (self.getCost) self.upgradableRTSLayerHudPaintable.textX self.upgradableRTSLayerHudPaintable.costY 0)
    None)
  (defn setCost [self cost]
    (setv self.cost cost)
    None)
  (defn getCost [self]
    (return self.cost)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil

