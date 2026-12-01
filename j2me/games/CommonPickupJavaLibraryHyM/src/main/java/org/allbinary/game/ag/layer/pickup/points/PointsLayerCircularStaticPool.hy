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
; package org.allbinary.game.ag.layer.pickup.points
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.layer.AllBinaryLayerCircularPool [AllBinaryLayerCircularPool])
(defclass [java_inherited_overloads] PointsLayerCircularStaticPool [AllBinaryLayerCircularPool]
  (defn __init__ [self allbinaryLayerFactoryInterface total]
    (import org.allbinary.layer.AllBinaryLayerFactoryInterface [AllBinaryLayerFactoryInterface])
    (. (super) (__init__))
    (java_super_call (super) "initAllBinaryLayerCircularPool" allbinaryLayerFactoryInterface total)
    None)
  (defn visit [self sourceLayerInterface]
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv pointsLayer (self.getNextInstance))
    (setv scoreableInterface sourceLayerInterface)
    (pointsLayer.visit scoreableInterface)
    None))

; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerFactoryInterface import AllBinaryLayerFactoryInterface

