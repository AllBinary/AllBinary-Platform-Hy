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
; package org.allbinary.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LayerDistanceUtil []
  (setv #^ LayerDistanceUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (setv self.mathUtil (MathUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return LayerDistanceUtil.instance))
  (defn getDistance [self layerInterface layerInterface2]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv dx (- (+ (layerInterface.getXP) (layerInterface.getHalfWidth)) (+ (layerInterface2.getXP) (layerInterface2.getHalfWidth))))
    (setv dy (- (+ (layerInterface.getYP) (layerInterface.getHalfHeight)) (+ (layerInterface2.getYP) (layerInterface2.getHalfHeight))))
    (return (int (self.mathUtil.sqrt (+ (* dx dx) (* dy dy))))))
  (defn getDistance3D [self layerInterface layerInterface2]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv dx (- (+ (layerInterface.getXP) (layerInterface.getHalfWidth)) (+ (layerInterface2.getXP) (layerInterface2.getHalfWidth))))
    (setv dy (- (+ (layerInterface.getYP) (layerInterface.getHalfHeight)) (+ (layerInterface2.getYP) (layerInterface2.getHalfHeight))))
    (setv dz (- (+ (layerInterface.getZP) (layerInterface.getHalfDepth)) (+ (layerInterface2.getZP) (layerInterface2.getHalfDepth))))
    (return (int (self.mathUtil.sqrt (+ (* dx dx) (* dy dy) (* dz dz))))))
  (defn getDistanceAt [self layerInterface point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv dx (- (layerInterface.getXP) (point.getX)))
    (setv dy (- (layerInterface.getYP) (point.getY)))
    (return (int (self.mathUtil.sqrt (+ (* dx dx) (* dy dy)))))))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.math.MathUtil import MathUtil
(defn _LayerDistanceUtil_instance []
  (return (LayerDistanceUtil)))

(lazy_static LayerDistanceUtil "instance" _LayerDistanceUtil_instance)

