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
; package org.allbinary.game.layer.waypoint.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass WaypointEventHandlerFactory []
  (setv #^ (get list WaypointEventHandler) eventHandlerArray None)
  (defn [staticmethod] getInstance [#^ Group groupInterface]
    (import org.allbinary.game.identification.Group [Group])
    (setv groupId (int (groupInterface.getGroupId)))
    (return (get WaypointEventHandlerFactory.eventHandlerArray groupId)))
  (defn [staticmethod] removeAll []
    (for [index (range (if (and (<= (setx _jw (- (len WaypointEventHandlerFactory.eventHandlerArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (. (get WaypointEventHandlerFactory.eventHandlerArray index) (removeAllListeners)))
    None))

; from org.allbinary.game.identification.Group import Group
(defn _WaypointEventHandlerFactory_eventHandlerArray []
  (import org.allbinary.game.layer.waypoint.event.WaypointEventHandler [WaypointEventHandler])
  (import org.allbinary.game.layer.waypoint.event.WaypointEventHandler [WaypointEventHandler])
  (import org.allbinary.game.layer.waypoint.event.WaypointEventHandler [WaypointEventHandler])
  (import org.allbinary.game.layer.waypoint.event.WaypointEventHandler [WaypointEventHandler])
  (import org.allbinary.game.layer.waypoint.event.WaypointEventHandler [WaypointEventHandler])
  (import org.allbinary.game.layer.waypoint.event.WaypointEventHandler [WaypointEventHandler])
  (import org.allbinary.game.layer.waypoint.event.WaypointEventHandler [WaypointEventHandler])
  (import org.allbinary.game.layer.waypoint.event.WaypointEventHandler [WaypointEventHandler])
  (import org.allbinary.game.layer.waypoint.event.WaypointEventHandler [WaypointEventHandler])
  (import org.allbinary.game.layer.waypoint.event.WaypointEventHandler [WaypointEventHandler])
  (return [(WaypointEventHandler) (WaypointEventHandler) (WaypointEventHandler) (WaypointEventHandler) (WaypointEventHandler) (WaypointEventHandler) (WaypointEventHandler) (WaypointEventHandler) (WaypointEventHandler) (WaypointEventHandler)]))

(lazy_static WaypointEventHandlerFactory "eventHandlerArray" _WaypointEventHandlerFactory_eventHandlerArray)

