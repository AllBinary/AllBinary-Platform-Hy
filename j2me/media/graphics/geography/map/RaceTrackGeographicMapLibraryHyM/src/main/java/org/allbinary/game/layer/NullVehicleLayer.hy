; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.VehicleLayerInterface [VehicleLayerInterface])
(defclass NullVehicleLayer [VehicleLayerInterface]
  (setv #^ NullVehicleLayer NULL_VEHICLE_LAYER None)
  (defn getName [self]
    (raise (RuntimeError)))
  (defn getGroupInterface [self]
    (import org.allbinary.game.identification.Group [Group])
    (raise (RuntimeError)))
  (defn setPosition [self #^ int x #^ int y #^ int z]
    (raise (RuntimeError)))
  (defn getHeight [self]
    (raise (RuntimeError)))
  (defn getWidth [self]
    (raise (RuntimeError)))
  (defn getHalfHeight [self]
    (raise (RuntimeError)))
  (defn getHalfWidth [self]
    (raise (RuntimeError)))
  (defn getXP [self]
    (raise (RuntimeError)))
  (defn getYP [self]
    (raise (RuntimeError)))
  (defn getZP [self]
    (raise (RuntimeError)))
  (defn getX2 [self]
    (raise (RuntimeError)))
  (defn getY2 [self]
    (raise (RuntimeError)))
  (defn getZ2 [self]
    (raise (RuntimeError)))
  (defn isVisible [self]
    (raise (RuntimeError)))
  (defn moveDXYZ [self #^ int dx #^ int dy #^ int dz]
    (raise (RuntimeError)))
  (defn setVisible [self #^ bool visible]
    (raise (RuntimeError)))
  (defn implmentsTickableInterface [self]
    (raise (RuntimeError)))
  (defn implmentsCollidableInterface [self]
    (raise (RuntimeError)))
  (defn implmentsGameInputInterface [self]
    (raise (RuntimeError)))
  (defn implmentsArtificialIntelligenceCompositeInterface [self]
    (raise (RuntimeError)))
  (defn getType [self]
    (raise (RuntimeError)))
  (defn getVehicleProperties [self]
    (raise (RuntimeError)))
  (defn getGameKeyEventList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn getSpeedBasicDecimal [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (raise (RuntimeError)))
  (defn isReadyForExplosion [self]
    (raise (RuntimeError)))
  (defn getRotationAnimationInterface [self]
    (import org.allbinary.animation.RotationAnimation [RotationAnimation])
    (raise (RuntimeError)))
  (defn setRotationAnimationInterface [self #^ RotationAnimation animationInterface]
    (import org.allbinary.animation.RotationAnimation [RotationAnimation])
    (raise (RuntimeError)))
  (defn isDestroyed [self]
    (raise (RuntimeError)))
  (defn isFinish [self]
    (raise (RuntimeError)))
  (defn getFinalPosition [self]
    (raise (RuntimeError)))
  (defn handleFinish [self]
    (raise (RuntimeError)))
  (defn getGeographicMapCellPositionTracking [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking [GeographicMapCellPositionTracking])
    (raise (RuntimeError)))
  (defn getGeographicMapCellHistoryArray [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (raise (RuntimeError)))
  (defn setGeographicMapCellHistoryArray [self #^ (get list GeographicMapCellHistory) geographicMapCellHistory]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (raise (RuntimeError)))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.RotationAnimation import RotationAnimation
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking import GeographicMapCellPositionTracking
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _NullVehicleLayer_NULL_VEHICLE_LAYER []
  (return (NullVehicleLayer)))

(lazy_static NullVehicleLayer "NULL_VEHICLE_LAYER" _NullVehicleLayer_NULL_VEHICLE_LAYER)

