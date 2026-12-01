; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RTSLayer2LogHelper []
  (setv #^ RTSLayer2LogHelper instance None)
  (defn [staticmethod] getInstance []
    (return RTSLayer2LogHelper.instance))
  (defn steeringUp [self pathFindingLayerInterface]
    None)
  (defn steeringFireOrStop [self pathFindingLayerInterface]
    None)
  (defn buildingAbove [self pathFindingLayerInterface]
    None)
  (defn buildingChaseLeft [self pathFindingLayerInterface angle]
    None)
  (defn buildingChaseRight [self pathFindingLayerInterface angle]
    None)
  (defn buildingDown [self pathFindingLayerInterface]
    None)
  (defn buildingChaseDown [self pathFindingLayerInterface angle]
    None)
  (defn buildingChaseUp [self pathFindingLayerInterface angle]
    None)
  (defn buildingLeft [self]
    None)
  (defn buildingRight [self]
    None))

(defn _RTSLayer2LogHelper_instance []
  (return (RTSLayer2LogHelper)))

(lazy_static RTSLayer2LogHelper "instance" _RTSLayer2LogHelper_instance)

