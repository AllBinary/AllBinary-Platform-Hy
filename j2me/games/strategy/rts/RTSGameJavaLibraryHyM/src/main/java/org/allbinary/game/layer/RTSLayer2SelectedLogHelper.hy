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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.RTSLayer2LogHelper [RTSLayer2LogHelper])
(defclass [java_inherited_overloads] RTSLayer2SelectedLogHelper [RTSLayer2LogHelper]
  (setv #^ RTSLayer2SelectedLogHelper instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "TRACK_TO_FIRE_OR_MOVE" None))
    (. (vars self) (setdefault "BUILDING_CHASE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.TRACK_TO_FIRE_OR_MOVE "trackTo:fireOrMove")
    (setv self.BUILDING_CHASE "buildingChase")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return RTSLayer2SelectedLogHelper.instanceC))
  (defn steeringUp [self #^ PathFindingLayerInterface pathFindingLayerInterface]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append " steering - Up"))) self self.TRACK_TO_FIRE_OR_MOVE)
    None)
  (defn steeringFireOrStop [self #^ PathFindingLayerInterface pathFindingLayerInterface]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append " steering - Fire/All Stop"))) self self.TRACK_TO_FIRE_OR_MOVE)
    None)
  (defn buildingAbove [self #^ PathFindingLayerInterface pathFindingLayerInterface]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append " Building Above"))) self self.BUILDING_CHASE)
    None)
  (defn buildingChaseLeft [self #^ PathFindingLayerInterface pathFindingLayerInterface #^ int angle]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append " steering - Going Left: ") (appendint angle))) self self.BUILDING_CHASE)
    None)
  (defn buildingChaseRight [self #^ PathFindingLayerInterface pathFindingLayerInterface #^ int angle]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append " steering - Going Right: ") (appendint angle))) self self.BUILDING_CHASE)
    None)
  (defn buildingDown [self #^ PathFindingLayerInterface pathFindingLayerInterface]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append " Building Below"))) self self.BUILDING_CHASE)
    None)
  (defn buildingChaseDown [self #^ PathFindingLayerInterface pathFindingLayerInterface #^ int angle]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append " steering - Going Down: ") (appendint angle))) self self.BUILDING_CHASE)
    None)
  (defn buildingChaseUp [self #^ PathFindingLayerInterface pathFindingLayerInterface #^ int angle]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append " steering - Going Up: ") (appendint angle))) self self.BUILDING_CHASE)
    None)
  (defn buildingLeft [self #^ PathFindingLayerInterface pathFindingLayerInterface]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append " Building Left"))) self self.BUILDING_CHASE)
    None)
  (defn buildingRight [self #^ PathFindingLayerInterface pathFindingLayerInterface]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append " Building Right"))) self self.BUILDING_CHASE)
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _RTSLayer2SelectedLogHelper_instanceC []
  (return (RTSLayer2SelectedLogHelper)))

(lazy_static RTSLayer2SelectedLogHelper "instanceC" _RTSLayer2SelectedLogHelper_instanceC)

