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
; package org.allbinary.game.layer.geological.resources
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.waypoint.WaypointInfoHudPaintable [WaypointInfoHudPaintable])
(defclass [java_inherited_overloads] GeologicalResourceInfoHudPaintable [WaypointInfoHudPaintable]
  (setv #^ str RESOURCES "Resources: ")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "keyvalueDrawString_pGeologicalResourceInfoHudPaintable" None))
    (. (vars self) (setdefault "fontHeight" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "keyvalueDrawString_pGeologicalResourceInfoHudPaintable" (vars self))
      (setv self.keyvalueDrawString_pGeologicalResourceInfoHudPaintable None))
    (setv self.fontHeight 0)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.draw.KeyValueDrawCharArray [KeyValueDrawCharArray])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.keyvalueDrawString_pGeologicalResourceInfoHudPaintable (KeyValueDrawCharArray GeologicalResourceInfoHudPaintable.RESOURCES self.textX))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "updateMeasurement" graphics)
    (setv font (graphics.getFont))
    (setv self.fontHeight (* 2 (font.getHeight)))
    None)
  (defn updateSelectionInfo [self]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (java_super_call (super) "updateSelectionInfo")
    (setv rtsLayer self.rtsLayerP)
    (setv list_ (rtsLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList))
    (setv total 0)
    (setv index (list_.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv geographicMapCellPosition (list_.get index))
      (+= total (. (geographicMapCellPosition.getGeologicalResource) (getTotal))))
    (self.keyvalueDrawString_pGeologicalResourceInfoHudPaintable.update (. (self.getPrimitiveLongUtil) (getCharArray total)) (. (self.getPrimitiveLongUtil) (getCurrentTotalDigits)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paint" graphics)
    (self.keyvalueDrawString_pGeologicalResourceInfoHudPaintable.paint graphics (if (and (<= (setx _jw (+ self.y self.fontHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.graphics.draw.KeyValueDrawCharArray import KeyValueDrawCharArray

