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
; package org.allbinary.game.ag.life
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.health.HealthListenerInterface [HealthListenerInterface])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] HealthIncludingLifeBar [#* (java_bases Paintable HealthListenerInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationInterface" None))
    (. (vars self) (setdefault "life" None))
    (. (vars self) (setdefault "healthInterface" None))
    (. (vars self) (setdefault "allbinaryLayer" None))
    None)
  (defn _init_fields [self]
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    (when (not-in "life" (vars self))
      (setv self.life None))
    (when (not-in "healthInterface" (vars self))
      (setv self.healthInterface None))
    (when (not-in "allbinaryLayer" (vars self))
      (setv self.allbinaryLayer None))
    None)
  (defn [staticmethod] createHealthIncludingLifeBar [#^ AllBinaryLayer layerInterface #^ Life life #^ Health healthInterface #^ int location #^ int direction]
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.health.HealthBarTwodAnimation [HealthBarTwodAnimation])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (HealthIncludingLifeBar layerInterface life healthInterface (HealthBarTwodAnimation layerInterface location) direction)))
  (defn __init__ [self #^ AllBinaryLayer layerInterface #^ Life life #^ Health healthInterface #^ HealthBarAnimation animationInterface #^ int direction]
    (__class__._java_defaults self)
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.health.HealthBarAnimation [HealthBarAnimation])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.allbinaryLayer layerInterface)
    (setv self.animationInterface animationInterface)
    (setv self.life life)
    (setv self.healthInterface healthInterface)
    (self.healthInterface.addListener self)
    (self.onHealthChange)
    None)
  (defn onHealthChange [self]
    (self.animationInterface.onHealthChange (java_divide (* (+ (self.healthInterface.getHealth) (* (self.healthInterface.getMaxHealth) (self.life.get))) (self.allbinaryLayer.getWidth)) (+ (self.healthInterface.getMaxHealth) (* (self.healthInterface.getMaxHealth) (self.life.getStartLives)))))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintXY graphics 0 0)
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintThreedXYZ graphics 0 0 0)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.health.Health import Health
; from org.allbinary.game.health.HealthBarAnimation import HealthBarAnimation
; from org.allbinary.game.health.HealthBarTwodAnimation import HealthBarTwodAnimation
; from org.allbinary.game.health.HealthInterface import HealthInterface
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

