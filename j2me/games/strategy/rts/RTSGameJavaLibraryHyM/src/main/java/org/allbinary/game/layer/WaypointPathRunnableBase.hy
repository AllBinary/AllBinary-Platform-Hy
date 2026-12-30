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
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.thread.PriorityRunnable [PriorityRunnable])
(import org.allbinary.thread.RunnableInterface [RunnableInterface])
(defclass WaypointPathRunnableBase [#* (java_bases RunnableInterface PriorityRunnable)]
  (defn _init_fields [self]
    (import org.allbinary.math.LayerDistanceUtil [LayerDistanceUtil])
    (setv self.layerDistanceUtil (LayerDistanceUtil.getInstance))
    (setv self.pathFindingLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
    (setv self.targetPathFindingLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
    (setv self.priorityP 2147483647)
    (when (not-in "runningP" (vars self))
      (setv self.runningP False))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn isRunning [self]
    (return self.runningP))
  (defn setRunning [self #^ bool isRunning]
    (setv self.runningP isRunning)
    None)
  (defn setThread [self #^ JavaThread thread]
    None)
  (defn setTargetLayer [self #^ PathFindingLayerInterface waypointLayer]
    (setv self.targetPathFindingLayer waypointLayer)
    (self.setPriority)
    None)
  (defn setPriority [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv pathFindingLayer self.pathFindingLayer)
    (setv targetLayer self.targetPathFindingLayer)
    (when (is-not targetLayer None)
      (setv distance (self.layerDistanceUtil.getDistance targetLayer pathFindingLayer))
      (setv distanceCategory (java_idiv distance 70))
      (setv self.priorityP distanceCategory))
    None)
  (defn getTargetLayer [self]
    (return self.targetPathFindingLayer))
  (defn setUnitLayer [self #^ PathFindingLayerInterface unitLayer]
    (setv self.pathFindingLayer unitLayer)
    None)
  (defn getPriority [self]
    (return self.priorityP))
  (defn isDone [self]
    (return True))
  (defn run [self]
    None)
  (defn reset [self]
    None))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.math.LayerDistanceUtil import LayerDistanceUtil
(import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])

