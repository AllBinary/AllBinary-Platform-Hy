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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] BoundBounceAI [BasicAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "currentRelativeAngle" 0))
    (. (vars self) (setdefault "layerBounds" None))
    (. (vars self) (setdefault "boundsVisitorInterface" None))
    None)
  (defn _init_fields [self]
    (setv self.currentRelativeAngle 0)
    (when (not-in "layerBounds" (vars self))
      (setv self.layerBounds None))
    (when (not-in "boundsVisitorInterface" (vars self))
      (setv self.boundsVisitorInterface None))
    None)
  (defn __init__ [self ownerLayerInterface gameInput layerBounds boundsVisitorInterface]
    (__class__._java_defaults self)
    (import org.allbinary.bounds.BoundsVisitorInterface [BoundsVisitorInterface])
    (import org.allbinary.bounds.LayerBounds [LayerBounds])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv self.layerBounds layerBounds)
    (setv self.boundsVisitorInterface boundsVisitorInterface)
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (setv rectange (self.layerBounds.getRectangleP))
    (graphics.drawRect (. (rectange.getPoint) (getX)) (. (rectange.getPoint) (getY)) (rectange.getWidth) (rectange.getHeight))
    None)
  (defn processAI [self allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (self.layerBounds.visit self.boundsVisitorInterface)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.bounds.BoundsVisitorInterface import BoundsVisitorInterface
; from org.allbinary.bounds.LayerBounds import LayerBounds
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

