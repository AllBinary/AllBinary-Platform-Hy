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
; package org.allbinary.game.layer.building
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.building.BuildingPropertiesFactory [BuildingPropertiesFactory])
(defclass [java_inherited_overloads] SimulatedBuildingPropertiesFactory [BuildingPropertiesFactory]
  (setv #^ SimulatedBuildingPropertiesFactory instanceC None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return SimulatedBuildingPropertiesFactory.instanceC))
  (defn getEfficiencyPerLevel [self #^ BuildingLayer buildingLayer]
    (return 0))
  (defn getDamageFloaters [self #^ BuildingLayer buildingLayer]
    (import org.allbinary.game.combat.damage.DamageFloaters [DamageFloaters])
    (setv damageFloaters (DamageFloaters.getInstance))
    (setv self.damageFloatersPaintableInterface damageFloaters)
    (return damageFloaters))
  (defn getHealthBar [self #^ BuildingLayer buildingLayer]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return (NullPaintable.getInstance)))
  (defn getHashtable [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return (. (StdUtil.getInstance) NULL_TABLE)))
  (defn getTrackingEvent [self #^ BuildingLayer buildingLayer]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (return (TrackingEvent (TrackingEventHandler.getInstance)))))

; from org.allbinary.game.combat.damage.DamageFloaters import DamageFloaters
; from org.allbinary.game.tracking.TrackingEvent import TrackingEvent
; from org.allbinary.game.tracking.TrackingEventHandler import TrackingEventHandler
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _SimulatedBuildingPropertiesFactory_instanceC []
  (return (SimulatedBuildingPropertiesFactory)))

(lazy_static SimulatedBuildingPropertiesFactory "instanceC" _SimulatedBuildingPropertiesFactory_instanceC)

