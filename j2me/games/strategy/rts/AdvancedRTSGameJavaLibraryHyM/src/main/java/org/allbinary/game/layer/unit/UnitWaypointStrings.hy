; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.game.layer.unit
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass UnitWaypointStrings []
  (setv #^ UnitWaypointStrings instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv self.PATHING "Pathing")
    (setv self.WANDERING "Order?")
    (setv self.THINKING "Thinking")
    (setv self.THINKING_ABOUT_TARGET "Hmmm")
    (setv self.TARGET "Target")
    (setv self.KILL "Kill!")
    (setv self.STOP "Stop")
    (setv self.WAYPOINT_DESTROYED_SHORT "Uh Oh")
    (setv self.WAYPOINT_DESTROYED "Waypoint Destroyed")
    (setv self.ALL_VISITED_SHORT "Arrived")
    (setv self.ALL_VISITED "All Visited")
    (setv self.ALREADY_THERE_SHORT "Again?")
    (setv self.ALREADY_THERE "Already There")
    (setv self.NEXT_PATH_NODE (+ (java_str (. (CommonLabels.getInstance) NEXT)) " Path Node"))
    (setv self._ALL_VISITED_SHORT " Arrived")
    (setv self._ALREADY_THERE_SHORT " Again?")
    (setv self.VISITED_MOST_OF_THE_PATH " visited most of the path")
    (setv self.RETURNING_AS_WAYPOINT_PATH_LIST " returning as waypointPathsList was runningWaypointPathList")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return UnitWaypointStrings.instance)))

; from org.allbinary.string.CommonLabels import CommonLabels
(defn _UnitWaypointStrings_instance []
  (return (UnitWaypointStrings)))

(lazy_static UnitWaypointStrings "instance" _UnitWaypointStrings_instance)

