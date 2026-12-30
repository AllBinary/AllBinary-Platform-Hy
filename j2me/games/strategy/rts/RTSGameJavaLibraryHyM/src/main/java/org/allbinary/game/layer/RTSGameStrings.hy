; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
(defclass RTSGameStrings []
  (setv #^ RTSGameStrings instance None)
  (defn _init_fields [self]
    (setv self.DRAG_TO_SPOT "Please Drag")
    (setv self.NOT_YOURS "Not Yours")
    (setv self.NEW_UNIT "New Unit")
    (setv self.NEW_WAYPOINT "New Waypoint")
    (setv self.BUILDING "Building")
    (setv self.UPGRADE "Upgrading")
    (setv self.DOWNGRADE "Downgrading")
    (setv self.NO_MONEY "Not Enough Money")
    (setv self.SPOT_TAKEN "Spot Taken")
    (setv self.BUILDING_COLLISION "Building Collision")
    (setv self.STRUCTURE_TO_CLOSE "Building To Close")
    (setv self.MAP_EDGE "Map Edge")
    (setv self.ROAD_COLLISION "Road Collision")
    (setv self.SELECT_BUILD_SPOT "Select Build Spot")
    (setv self.BUILD_ON_PATH "Not On Path")
    (setv self.DRAGGABLE "Draggable")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return RTSGameStrings.instance)))

(defn _RTSGameStrings_instance []
  (return (RTSGameStrings)))

(lazy_static RTSGameStrings "instance" _RTSGameStrings_instance)

