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
; package org.allbinary.game.terrain
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicTerrainInfo []
  (setv #^ BasicTerrainInfo NULL_BASIC_TERRAIN_INFO None)
  (defn _init_fields [self]
    (when (not-in "angle" (vars self))
      (setv self.angle None))
    None)
  (defn __init__ [self angle]
    (import org.allbinary.math.Angle [Angle])
    (__class__._init_fields self)
    (setv self.angle angle)
    None)
  (defn getAngle [self]
    (import org.allbinary.math.Angle [Angle])
    (return self.angle))
  (defn setAngle [self angle]
    (import org.allbinary.math.Angle [Angle])
    (setv self.angle angle)
    None))

; from org.allbinary.math.Angle import Angle
; from org.allbinary.math.AngleFactory import AngleFactory
(defn _BasicTerrainInfo_NULL_BASIC_TERRAIN_INFO []
  (import org.allbinary.math.AngleFactory [AngleFactory])
  (return (BasicTerrainInfo (. (AngleFactory.getInstance) NOT_ANGLE))))

(lazy_static BasicTerrainInfo "NULL_BASIC_TERRAIN_INFO" _BasicTerrainInfo_NULL_BASIC_TERRAIN_INFO)

