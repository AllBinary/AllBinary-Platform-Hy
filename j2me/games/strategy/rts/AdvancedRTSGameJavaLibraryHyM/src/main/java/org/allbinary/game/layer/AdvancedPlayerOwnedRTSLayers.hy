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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.layer.PlayerOwnedRTSLayers [PlayerOwnedRTSLayers])
(defclass [java_inherited_overloads] AdvancedPlayerOwnedRTSLayers [PlayerOwnedRTSLayers]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "unitsList" None))
    (. (vars self) (setdefault "waypointsList" None))
    (. (vars self) (setdefault "buildingList" None))
    (. (vars self) (setdefault "baseList" None))
    (. (vars self) (setdefault "garrisonList" None))
    (. (vars self) (setdefault "houseList" None))
    (. (vars self) (setdefault "labList" None))
    (. (vars self) (setdefault "factoryList" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.unitsList (BasicArrayListD))
    (setv self.waypointsList (BasicArrayListD))
    (setv self.buildingList (BasicArrayListD))
    (setv self.baseList (BasicArrayListD))
    (setv self.garrisonList (BasicArrayListD))
    (setv self.houseList (BasicArrayListD))
    (setv self.labList (BasicArrayListD))
    (setv self.factoryList (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn addUnit [self rtsLayer]
    (self.unitsList.add rtsLayer)
    (self.rtsLayerList.add rtsLayer)
    None)
  (defn addWaypoint [self rtsLayer]
    (self.waypointsList.add rtsLayer)
    (self.rtsLayerList.add rtsLayer)
    None)
  (defn addBase [self rtsLayer]
    (self.baseList.add rtsLayer)
    (self.buildingList.add rtsLayer)
    (self.rtsLayerList.add rtsLayer)
    None)
  (defn addGarrison [self rtsLayer]
    (self.garrisonList.add rtsLayer)
    (self.buildingList.add rtsLayer)
    (self.rtsLayerList.add rtsLayer)
    None)
  (defn addHouse [self rtsLayer]
    (self.houseList.add rtsLayer)
    (self.buildingList.add rtsLayer)
    (self.rtsLayerList.add rtsLayer)
    None)
  (defn addLab [self rtsLayer]
    (self.labList.add rtsLayer)
    (self.buildingList.add rtsLayer)
    (self.rtsLayerList.add rtsLayer)
    None)
  (defn addFactory [self rtsLayer]
    (self.factoryList.add rtsLayer)
    (self.buildingList.add rtsLayer)
    (self.rtsLayerList.add rtsLayer)
    None)
  (defn removeUnit [self gameLayer]
    (self.unitsList.remove gameLayer)
    (self.rtsLayerList.remove gameLayer)
    None)
  (defn removeWaypoint [self gameLayer]
    (self.waypointsList.remove gameLayer)
    (self.rtsLayerList.remove gameLayer)
    None)
  (defn getUnitsList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.unitsList))
  (defn getWaypointsList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.waypointsList))
  (defn getBaseList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.baseList))
  (defn getGarrisonList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.garrisonList))
  (defn getHouseList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.houseList))
  (defn getLabList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.labList))
  (defn getFactoryList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.factoryList))
  (defn getTotalBuildings [self]
    (return (+ (self.baseList.size) (self.garrisonList.size) (self.houseList.size) (self.labList.size) (self.factoryList.size))))
  (defn removeBuilding [self layerInterface]
    (self.buildingList.add layerInterface)
    (cond
      (. (self.getBaseList) (remove layerInterface))
        (self.rtsLayerList.remove layerInterface)
      (. (self.getFactoryList) (remove layerInterface))
        (self.rtsLayerList.remove layerInterface)
      (. (self.getGarrisonList) (remove layerInterface))
        (self.rtsLayerList.remove layerInterface)
      (. (self.getLabList) (remove layerInterface))
        (self.rtsLayerList.remove layerInterface)
      (. (self.getHouseList) (remove layerInterface))
        (self.rtsLayerList.remove layerInterface))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (java_super_call (super) "toString"))
    (stringBuffer.append " Bases: ")
    (stringBuffer.appendint (. (self.getBaseList) (size)))
    (stringBuffer.append " Factory: ")
    (stringBuffer.appendint (. (self.getFactoryList) (size)))
    (stringBuffer.append " Garrison: ")
    (stringBuffer.appendint (. (self.getGarrisonList) (size)))
    (stringBuffer.append " Labs: ")
    (stringBuffer.appendint (. (self.getLabList) (size)))
    (stringBuffer.append " Houses: ")
    (stringBuffer.appendint (. (self.getHouseList) (size)))
    (stringBuffer.append " Waypoints: ")
    (stringBuffer.appendint (. (self.getWaypointsList) (size)))
    (stringBuffer.append " Units: ")
    (stringBuffer.appendint (. (self.getUnitsList) (size)))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getBuildingList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.buildingList)))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

