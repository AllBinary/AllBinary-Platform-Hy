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
; package org.allbinary.game.layer.waypoint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
(defclass [java_inherited_overloads] WaypointInfoHudPaintable [SelectionHudPaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "keyvalueDrawString" None))
    (. (vars self) (setdefault "rtsLayerP" None))
    (. (vars self) (setdefault "textLine2Y" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
    (when (not-in "keyvalueDrawString" (vars self))
      (setv self.keyvalueDrawString None))
    (setv self.rtsLayerP NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
    (when (not-in "textLine2Y" (vars self))
      (setv self.textLine2Y 0))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.draw.KeyValueDrawString [KeyValueDrawString])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.keyvalueDrawString (KeyValueDrawString "Owner: " self.textX))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "updateMeasurement" graphics)
    (setv font (graphics.getFont))
    (setv self.textLine2Y (+ self.y (font.getHeight)))
    None)
  (defn updateSelectionInfo [self]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (setv rtsLayer self.rtsLayerP)
    (self.setName (rtsLayer.getName))
    (self.setAnimationInterface (rtsLayer.getVerticleBuildAnimationInterface))
    (self.keyvalueDrawString.update (. (rtsLayer.getParentLayer) (getName)))
    None)
  (defn setRtsLayer [self #^ RTSLayer rtsLayer]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (setv self.rtsLayerP rtsLayer)
    None)
  (defn getRtsLayer [self]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (return self.rtsLayerP))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paint" graphics)
    (self.keyvalueDrawString.paint graphics self.textLine2Y)
    (. (self.getAnimationInterface) (paintXY graphics self.imageX self.y))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.layer.NullPathFindingLayer import NullPathFindingLayer
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.graphics.draw.KeyValueDrawString import KeyValueDrawString

