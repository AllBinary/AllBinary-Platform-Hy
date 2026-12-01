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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RTSLayerUtil []
  (setv #^ RTSLayerUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.identification.GroupCommonFactory [GroupCommonFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.groupCommonFactory (GroupCommonFactory.getInstance))
    (setv self.MAX_RELOAD_TIME (int (/ (int 2147483647) 100000)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return RTSLayerUtil.instance))
  (defn createWeaponProperties [self weaponProperties currentLevel lastLevel]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (setv reloadTime (weaponProperties.getReloadTime))
    (cond
      (> lastLevel currentLevel)
        (setv reloadTime (+ reloadTime 50))
      (< lastLevel currentLevel)
        (setv reloadTime (- reloadTime 50)))
    (setv newWeaponProperties (WeaponProperties reloadTime (weaponProperties.getTargetingTime) (. (weaponProperties.getSpeed) (getUnscaled)) (* (java_divide (weaponProperties.getDamage) lastLevel) currentLevel) (weaponProperties.getDissipation)))
    (return newWeaponProperties))
  (defn downgrade [self rtsLayer]
    (import org.allbinary.game.part.PartInterface [PartInterface])
    (import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
    (rtsLayer.setLevel (- (rtsLayer.getLevel) 1))
    (setv partInterfaceArray (rtsLayer.getPartInterfaceArray))
    (setv size (len partInterfaceArray))
    (setv partInterface None)
    (setv index size)
    (while (>= (setx index (- index 1)) 0)
      (setv partInterface (get partInterfaceArray index))
      (partInterface.setWeaponProperties (self.createWeaponProperties (partInterface.getWeaponProperties) (rtsLayer.getLevel) (+ (rtsLayer.getLevel) 1))))
    (rtsLayer.select)
    None)
  (defn upgrade [self rtsLayer]
    (import org.allbinary.game.part.PartInterface [PartInterface])
    (import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
    (rtsLayer.setLevel (+ (rtsLayer.getLevel) 1))
    (setv partInterfaceArray (rtsLayer.getPartInterfaceArray))
    (setv size (len partInterfaceArray))
    (setv partInterface None)
    (setv index size)
    (while (>= (setx index (- index 1)) 0)
      (setv partInterface (get partInterfaceArray index))
      (partInterface.setWeaponProperties (self.createWeaponProperties (partInterface.getWeaponProperties) (rtsLayer.getLevel) (- (rtsLayer.getLevel) 1))))
    (rtsLayer.select)
    None)
  (defn getCostExponential [self cost]
    (return (int (/ (* cost cost cost) (* cost 1000)))))
  (defn getWeaponPropertiesCost [self weaponProperties]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (setv cost (+ (weaponProperties.getDamage) (weaponProperties.getRange) (>> (java_divide self.MAX_RELOAD_TIME (weaponProperties.getReloadTime)) 1)))
    (setv cost (self.getCostExponential cost))
    (return cost))
  (defn getCost [self rtsLayer]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.part.PartInterface [PartInterface])
    (import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
    (setv total 0)
    (setv partInterfaceArray (rtsLayer.getPartInterfaceArray))
    (setv size (len partInterfaceArray))
    (setv partInterface None)
    (setv weaponProperties None)
    (for [index (range (- size 1) (- 0 1) (- 1))]
      (setv partInterface (get partInterfaceArray index))
      (setv weaponProperties (partInterface.getWeaponProperties))
      (+= total (self.getWeaponPropertiesCost weaponProperties)))
    (return total))
  (defn getDowngradeCost [self rtsLayer]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.part.PartInterface [PartInterface])
    (import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv partInterfaceArray (rtsLayer.getPartInterfaceArray))
    (setv size (len partInterfaceArray))
    (setv downgradeCost 0)
    (setv partInterface None)
    (setv weaponProperties None)
    (setv downgradeWeaponCost 0)
    (setv currentWeaponCost 0)
    (for [index (range (- size 1) (- 0 1) (- 1))]
      (setv partInterface (get partInterfaceArray index))
      (setv weaponProperties (partInterface.getWeaponProperties))
      (setv downgradeWeaponCost (self.getWeaponPropertiesCost (self.createWeaponProperties weaponProperties (- (rtsLayer.getLevel) 1) (rtsLayer.getLevel))))
      (setv currentWeaponCost (self.getWeaponPropertiesCost weaponProperties))
      (+= downgradeCost (- currentWeaponCost downgradeWeaponCost)))
    (setv downgradeCost (int (/ (* downgradeCost 9) 10)))
    (self.logUtil.putF (str (. (StringMaker) (append "Total Cost: ") (appendint downgradeCost))) self "getDowngradeCost")
    (return downgradeCost))
  (defn getUpgradeCost [self rtsLayer]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.part.PartInterface [PartInterface])
    (import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv upgradeCost 0)
    (setv partInterfaceArray (rtsLayer.getPartInterfaceArray))
    (setv size (len partInterfaceArray))
    (setv partInterface None)
    (setv weaponProperties None)
    (setv upgradedWeaponCost 0)
    (setv currentWeaponCost 0)
    (for [index (range (- size 1) (- 0 1) (- 1))]
      (setv partInterface (get partInterfaceArray index))
      (setv weaponProperties (partInterface.getWeaponProperties))
      (setv upgradedWeaponCost (self.getWeaponPropertiesCost (self.createWeaponProperties weaponProperties (+ (rtsLayer.getLevel) 1) (rtsLayer.getLevel))))
      (setv currentWeaponCost (self.getWeaponPropertiesCost weaponProperties))
      (+= upgradeCost (- upgradedWeaponCost currentWeaponCost)))
    (self.logUtil.putF (str (. (StringMaker) (append "Total Cost: ") (appendint upgradeCost))) self "getUpgradeCost")
    (return upgradeCost))
  (defn destroyAndClear [self list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv rtsLayer None)
    (for [index (range (- (list_.size) 1) (- 0 1) (- 1))]
      (setv rtsLayer (list_.get index))
      (rtsLayer.setDestroyed True))
    (list_.clear)
    None)
  (defn createFakeRTSLayerHashtable [self baseRaceTrackGeographicMap]
    (import org.allbinary.game.layer.FakeLayerManager [FakeLayerManager])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.identification.BasicGroupFactory [BasicGroupFactory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap [BaseRaceTrackGeographicMap])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv hashtable (. (StdUtil.getInstance) (createHashtable)))
    (setv layerManager (FakeLayerManager GameInfo.NONE))
    (layerManager.setGeographicMapInterface [baseRaceTrackGeographicMap])
    (hashtable.put AllBinaryGameLayerManager.ID layerManager)
    (hashtable.put (. (DirectionFactory.getInstance) NAME) (. (DirectionFactory.getInstance) LEFT))
    (hashtable.put self.groupCommonFactory.ID (. (BasicGroupFactory.getInstance) NONE_ARRAY))
    (return hashtable)))

; from org.allbinary.game.identification.GroupCommonFactory import GroupCommonFactory
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.identification.BasicGroupFactory import BasicGroupFactory
; from org.allbinary.game.part.PartInterface import PartInterface
; from org.allbinary.game.part.weapon.BasicWeaponPart import BasicWeaponPart
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap import BaseRaceTrackGeographicMap
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _RTSLayerUtil_instance []
  (return (RTSLayerUtil)))

(lazy_static RTSLayerUtil "instance" _RTSLayerUtil_instance)

