; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.input.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PrimaryWaypointHelper []
  (setv #^ PrimaryWaypointHelper instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
    (setv self.waypointLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
    None)
  (defn [staticmethod] getInstance []
    (return PrimaryWaypointHelper.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getWaypointLayer [self]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (return self.waypointLayer))
  (defn setWaypointLayer [self #^ WaypointLayer waypointLayer]
    (import org.allbinary.game.layer.waypoint.WaypointLayer [WaypointLayer])
    (setv self.waypointLayer waypointLayer)
    None))

; from org.allbinary.game.layer.NullPathFindingLayer import NullPathFindingLayer
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.waypoint.WaypointLayer import WaypointLayer
(defn _PrimaryWaypointHelper_instance []
  (return (PrimaryWaypointHelper)))

(lazy_static PrimaryWaypointHelper "instance" _PrimaryWaypointHelper_instance)

