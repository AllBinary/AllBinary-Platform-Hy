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
; package org.allbinary.game.graphics.hud
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HudGraphicsPosition []
  (setv #^ HudGraphicsPosition NULL_HUD_GRAPHICS_POSITION None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (when (not-in "anchor" (vars self))
      (setv self.anchor 0))
    (setv self.point (. (PointFactory.getInstance) ZERO_ZERO))
    None)
  (defn __init__ [self point anchor]
    (import org.allbinary.graphics.GPoint [GPoint])
    (__class__._init_fields self)
    (self.setAnchor anchor)
    (self.setPoint point)
    None)
  (defn getAnchor [self]
    (return self.anchor))
  (defn setAnchor [self anchor]
    (setv self.anchor anchor)
    None)
  (defn getPoint [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (return self.point))
  (defn setPoint [self point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv self.point point)
    None))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
(defn _HudGraphicsPosition_NULL_HUD_GRAPHICS_POSITION []
  (import org.allbinary.graphics.PointFactory [PointFactory])
  (return (HudGraphicsPosition (. (PointFactory.getInstance) ZERO_ZERO) 9)))

(lazy_static HudGraphicsPosition "NULL_HUD_GRAPHICS_POSITION" _HudGraphicsPosition_NULL_HUD_GRAPHICS_POSITION)

