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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RTSLayer2LogHelper []
  (setv #^ RTSLayer2LogHelper instance None)
  (defn [staticmethod] getInstance []
    (return RTSLayer2LogHelper.instance))
  (defn steeringUp [self #^ PathFindingLayerInterface pathFindingLayerInterface]
    None)
  (defn steeringFireOrStop [self #^ PathFindingLayerInterface pathFindingLayerInterface]
    None)
  (defn buildingAbove [self #^ PathFindingLayerInterface pathFindingLayerInterface]
    None)
  (defn buildingChaseLeft [self #^ PathFindingLayerInterface pathFindingLayerInterface #^ int angle]
    None)
  (defn buildingChaseRight [self #^ PathFindingLayerInterface pathFindingLayerInterface #^ int angle]
    None)
  (defn buildingDown [self #^ PathFindingLayerInterface pathFindingLayerInterface]
    None)
  (defn buildingChaseDown [self #^ PathFindingLayerInterface pathFindingLayerInterface #^ int angle]
    None)
  (defn buildingChaseUp [self #^ PathFindingLayerInterface pathFindingLayerInterface #^ int angle]
    None)
  (defn buildingLeft [self]
    None)
  (defn buildingRight [self]
    None))

(defn _RTSLayer2LogHelper_instance []
  (return (RTSLayer2LogHelper)))

(lazy_static RTSLayer2LogHelper "instance" _RTSLayer2LogHelper_instance)

