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
; package org.allbinary.game.health
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.Animation [Animation])
(defclass [java_inherited_overloads] HealthBarAnimation [Animation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicColorFactory" None))
    (. (vars self) (setdefault "x2" 0))
    (. (vars self) (setdefault "thickness" 0))
    (. (vars self) (setdefault "location" 0))
    (. (vars self) (setdefault "allbinaryLayer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (setv self.basicColorFactory (BasicColorFactory.getInstance))
    (when (not-in "x2" (vars self))
      (setv self.x2 0))
    (when (not-in "thickness" (vars self))
      (setv self.thickness 0))
    (when (not-in "location" (vars self))
      (setv self.location 0))
    (when (not-in "allbinaryLayer" (vars self))
      (setv self.allbinaryLayer None))
    None)
  (defn __init__ [self #^ AllBinaryLayer layerInterface #^ int location]
    (__class__._java_defaults self)
    (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.allbinaryLayer layerInterface)
    (setv self.location location)
    (setv basicHudFactory (BasicHudFactory.getInstance))
    (when (and (!= self.location basicHudFactory.TOPLEFT) (!= self.location basicHudFactory.BOTTOMLEFT))
      (raise (Exception "Location Not Valid")))
    (cond
      (> (layerInterface.getWidth) 40)
        (setv self.thickness 3)
      (> (layerInterface.getWidth) 20)
        (setv self.thickness 2)
      True
        (setv self.thickness 1))
    None)
  (defn onHealthChange [self #^ int newX2]
    (setv self.x2 newX2)
    (setv quarter (>> (self.allbinaryLayer.getWidth) 2))
    (cond
      (> self.x2 (if (and (<= (setx _jw (* quarter 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (do
          (setv self.basicColor self.basicColorFactory.GREEN)
          (setv self.colorP (int self.basicColor)))
      (> self.x2 (if (and (<= (setx _jw (* quarter 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (do
          (setv self.basicColor self.basicColorFactory.YELLOW)
          (setv self.colorP (int self.basicColor)))
      (> self.x2 quarter)
        (do
          (setv self.basicColor self.basicColorFactory.ORANGE)
          (setv self.colorP (int self.basicColor)))
      True
        (do
          (setv self.basicColor self.basicColorFactory.RED)
          (setv self.colorP (int self.basicColor))))
    None)
  (defn getY [self]
    (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
    (setv basicHudFactory (BasicHudFactory.getInstance))
    (cond
      (= self.location basicHudFactory.TOPLEFT)
        (return (- (. (self.allbinaryLayer.getViewPosition) (getY)) 4))
      (= self.location basicHudFactory.BOTTOMLEFT)
        (return (+ (. (self.allbinaryLayer.getViewPosition) (getY2)) 4)))
    (return (- 1))))

; from org.allbinary.game.graphics.hud.BasicHudFactory import BasicHudFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

