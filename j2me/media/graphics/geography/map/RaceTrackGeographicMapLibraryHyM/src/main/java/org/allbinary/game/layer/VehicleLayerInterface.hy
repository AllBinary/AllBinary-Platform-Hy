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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.layer.LayerInterface [LayerInterface])
(import org.allbinary.game.layer.VehiclePropertiesCompositeInterface [VehiclePropertiesCompositeInterface])
; Java interface
(defclass [java_inherited_overloads] VehicleLayerInterface [#* (java_bases LayerInterface VehiclePropertiesCompositeInterface)]
  (defn getGameKeyEventList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getSpeedBasicDecimal [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (raise (NotImplementedError)))
  (defn isReadyForExplosion [self]
    (raise (NotImplementedError)))
  (defn getRotationAnimationInterface [self]
    (import org.allbinary.animation.RotationAnimation [RotationAnimation])
    (raise (NotImplementedError)))
  (defn setRotationAnimationInterface [self #^ RotationAnimation animationInterface]
    (import org.allbinary.animation.RotationAnimation [RotationAnimation])
    (raise (NotImplementedError)))
  (defn isDestroyed [self]
    (raise (NotImplementedError)))
  (defn isFinish [self]
    (raise (NotImplementedError)))
  (defn getFinalPosition [self]
    (raise (NotImplementedError)))
  (defn handleFinish [self]
    (raise (NotImplementedError)))
  (defn getGeographicMapCellPositionTracking [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking [GeographicMapCellPositionTracking])
    (raise (NotImplementedError)))
  (defn getGeographicMapCellHistoryArray [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (raise (NotImplementedError)))
  (defn setGeographicMapCellHistoryArray [self #^ (get list GeographicMapCellHistory) geographicMapCellHistory]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (raise (NotImplementedError))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.animation.RotationAnimation import RotationAnimation
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking import GeographicMapCellPositionTracking

