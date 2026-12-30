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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BuildingPropertiesFactory []
  (setv #^ BuildingPropertiesFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (setv self.damageFloatersPaintableInterface (NullPaintable.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BuildingPropertiesFactory.instance))
  (defn getEfficiencyPerLevel [self #^ BuildingLayer buildingLayer]
    (return (+ (java_divide 10000 (buildingLayer.getMaxLevel)) (% 10000 (buildingLayer.getMaxLevel)))))
  (defn getDamageFloaters [self #^ BuildingLayer buildingLayer]
    (import org.allbinary.game.combat.damage.DamageFloaters [DamageFloaters])
    (import org.allbinary.game.combat.damage.PtsDamageFloaters [PtsDamageFloaters])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (setv damageFloaters (DamageFloaters.getInstance))
    (if (. (Features.getInstance) (isFeature (. (GameFeatureFactory.getInstance) DAMAGE_FLOATERS)))
      (do
        (setv damageFloaters (PtsDamageFloaters buildingLayer))
        (setv self.damageFloatersPaintableInterface damageFloaters))
      (setv damageFloaters (DamageFloaters)))
    (return damageFloaters))
  (defn getHealthBar [self #^ BuildingLayer buildingLayer]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
    (import org.allbinary.game.health.HealthBar [HealthBar])
    (import org.allbinary.game.health.HealthBarTwodAnimation [HealthBarTwodAnimation])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv healthBar (NullPaintable.getInstance))
    (when (. (Features.getInstance) (isFeature (. (GameFeatureFactory.getInstance) HEALTH_BARS)))
      (setv healthBar (HealthBar buildingLayer (buildingLayer.getHealthInterface) (HealthBarTwodAnimation buildingLayer (. (BasicHudFactory.getInstance) BOTTOMLEFT)) (- 1))))
    (return healthBar))
  (defn getHashtable [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return (. (StdUtil.getInstance) (createHashtable))))
  (defn getTrackingEvent [self #^ BuildingLayer buildingLayer]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (return (TrackingEvent buildingLayer))))

; from org.allbinary.game.combat.damage.DamageFloaters import DamageFloaters
; from org.allbinary.game.combat.damage.PtsDamageFloaters import PtsDamageFloaters
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.game.graphics.hud.BasicHudFactory import BasicHudFactory
; from org.allbinary.game.health.HealthBar import HealthBar
; from org.allbinary.game.health.HealthBarTwodAnimation import HealthBarTwodAnimation
; from org.allbinary.game.tracking.TrackingEvent import TrackingEvent
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _BuildingPropertiesFactory_instance []
  (return (BuildingPropertiesFactory)))

(lazy_static BuildingPropertiesFactory "instance" _BuildingPropertiesFactory_instance)

