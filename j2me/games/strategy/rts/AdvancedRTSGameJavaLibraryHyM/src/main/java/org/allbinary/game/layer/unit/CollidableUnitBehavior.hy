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
; package org.allbinary.game.layer.unit
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.SteeringVisitor [SteeringVisitor])
(import org.allbinary.game.layer.CollidableRTSBehavior [CollidableRTSBehavior])
(defclass [java_inherited_overloads] CollidableUnitBehavior [CollidableRTSBehavior]
  (defclass [java_inherited_overloads] SimpleSteeringVisitor [SteeringVisitor]
    (defn __init__ [self]
      (. (super) (__init__))
      None)
    (defn visit [self #^ object anyType]
      (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
      (import org.allbinary.logic.NullUtil [NullUtil])
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (setv logUtil (LogUtil.getInstance))
      (try
        (setv ownerLayer anyType)
        (when (> (. (self.getList) (size)) 0)
          (setv allbinaryLayer (. (self.getList) (get 0)))
          (setv clear (self._java_outer.steer ownerLayer allbinaryLayer))
          (when clear
            (. (self.getList) (clear))
            (return (. (NullUtil.getInstance) NULL_OBJECT)))
          (return (. (BooleanFactory.getInstance) TRUE)))
        (return (. (NullUtil.getInstance) NULL_OBJECT))
        (except [e Exception]
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION self "visit" e)
          (return (. (NullUtil.getInstance) NULL_OBJECT))))
      None))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "layerPartialCellPositionsUtil" None))
    (. (vars self) (setdefault "simpleSteeringVisitor" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil [LayerPartialCellPositionsUtil])
    (setv self.layerPartialCellPositionsUtil (LayerPartialCellPositionsUtil.getInstance))
    (setv self.simpleSteeringVisitor (java_new_inner self CollidableUnitBehavior.SimpleSteeringVisitor))
    None)
  (defn __init__ [self #^ bool collidable]
    (__class__._java_defaults self)
    (. (super) (__init__ collidable))
    (__class__._init_fields self)
    None)
  (defn collideNone [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.layer.unit.UnitLayer [UnitLayer])
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (self.chase ownerLayer collidableInterfaceCompositeInterface)
    (setv rtsLayer collidableInterfaceCompositeInterface)
    (when (= (rtsLayer.getType) (UnitLayer.getStaticType))
      (self.collideUnit ownerLayer rtsLayer))
    None)
  (defn steer [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collidableInterfaceCompositeInterface]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (setv ownerUnitLayer ownerLayer)
    (setv unitLayer collidableInterfaceCompositeInterface)
    (setv angleInfo2 (. (unitLayer.getRotationAnimationInterface) (getAngleInfoP)))
    (setv angleInfo (. (ownerUnitLayer.getRotationAnimationInterface) (getAngleInfoP)))
    (setv angle (- (angleInfo.getAngle) (angleInfo2.getAngle)))
    (cond
      (or (< angle 90) (> angle 270))
        (return True)
      (or (>= angle 90) (<= angle 270))
        (do
          (. (ownerUnitLayer.getGameKeyEventList) (add (. (GameKeyEventFactory.getInstance) (getInstanceForKey ownerUnitLayer Canvas.RIGHT))))
          (return False)))
    (raise (Exception "Error")))
  (defn chase [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.layer.unit.UnitLayer [UnitLayer])
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv rtsLayer collidableInterfaceCompositeInterface)
    (when (= (rtsLayer.getType) (UnitLayer.getStaticType))
      (when (not (. (self.simpleSteeringVisitor.getList) (contains collidableInterfaceCompositeInterface)))
        (. (self.simpleSteeringVisitor.getList) (add collidableInterfaceCompositeInterface)))
      (setv ownerUnitLayer ownerLayer)
      (setv list_ (. (ownerUnitLayer.getUnitWaypointBehavior) (getSteeringVisitorList)))
      (when (not (list_.contains self.simpleSteeringVisitor))
        (list_.add self.simpleSteeringVisitor)))
    None)
  (defn collideUnit [self #^ CollidableCompositeLayer ownerLayer #^ UnitLayer unitLayer]
    (import org.allbinary.game.layer.unit.UnitLayer [UnitLayer])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.game.layer.TiledLayerUtil [TiledLayerUtil])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory [DropCellPositionHistory])
    (setv ownerUnitLayer ownerLayer)
    (setv partialPositionList (UnitLayer.getPartialpositionlist))
    (setv geographicMapCompositeInterface ownerUnitLayer.allBinaryGameLayerManagerP)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv basicGeographicMap geographicMapInterface)
    (setv dropCellPositionHistory (DropCellPositionHistory.getInstance))
    (setv tiledLayerUtil (TiledLayerUtil.getInstance))
    (setv tiledLayer (basicGeographicMap.getAllBinaryTiledLayer))
    (when (and (< (ownerLayer.getXP) (unitLayer.getXP)) (> (ownerLayer.getX2) (unitLayer.getXP)))
      (setv diff (+ (ownerLayer.getWidth) 1))
      (self.layerPartialCellPositionsUtil.getAllDXY basicGeographicMap ownerLayer (if (and (<= (setx _jw (- diff)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0 partialPositionList)
      (when (not (dropCellPositionHistory.anyCellPositionWithDrop partialPositionList))
        (setv x (- (unitLayer.getXP) diff))
        (setv y (ownerLayer.getYP))
        (setv x (tiledLayerUtil.keepOnMapX tiledLayer x (ownerLayer.getWidth)))
        (setv y (tiledLayerUtil.keepOnMapY tiledLayer y (ownerLayer.getHeight)))
        (ownerLayer.setPosition x y (ownerLayer.getZP)))
      (self.layerPartialCellPositionsUtil.getAllDXY basicGeographicMap unitLayer diff 0 partialPositionList)
      (when (not (dropCellPositionHistory.anyCellPositionWithDrop partialPositionList))
        (setv x (+ (unitLayer.getXP) diff))
        (setv y (unitLayer.getYP))
        (setv x (tiledLayerUtil.keepOnMapX tiledLayer x (unitLayer.getWidth)))
        (setv y (tiledLayerUtil.keepOnMapY tiledLayer y (unitLayer.getHeight)))
        (unitLayer.setPosition x y (unitLayer.getZP))))
    (when (and (< (ownerLayer.getYP) (unitLayer.getYP)) (> (ownerLayer.getY2) (unitLayer.getYP)))
      (setv diff (+ (ownerLayer.getHeight) 1))
      (self.layerPartialCellPositionsUtil.getAllDXY basicGeographicMap ownerLayer 0 (if (and (<= (setx _jw (- diff)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) partialPositionList)
      (when (not (dropCellPositionHistory.anyCellPositionWithDrop partialPositionList))
        (setv x (ownerLayer.getXP))
        (setv y (- (unitLayer.getYP) diff))
        (setv x (tiledLayerUtil.keepOnMapX tiledLayer x (ownerLayer.getWidth)))
        (setv y (tiledLayerUtil.keepOnMapY tiledLayer y (ownerLayer.getHeight)))
        (ownerLayer.setPosition x y (ownerLayer.getZP)))
      (self.layerPartialCellPositionsUtil.getAllDXY basicGeographicMap unitLayer 0 diff partialPositionList)
      (when (not (dropCellPositionHistory.anyCellPositionWithDrop partialPositionList))
        (setv x (unitLayer.getXP))
        (setv y (+ (unitLayer.getYP) diff))
        (setv x (tiledLayerUtil.keepOnMapX tiledLayer x (unitLayer.getWidth)))
        (setv y (tiledLayerUtil.keepOnMapY tiledLayer y (unitLayer.getHeight)))
        (unitLayer.setPosition x y (unitLayer.getZP))))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.layer.AdvancedRTSGameLayer import AdvancedRTSGameLayer
; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.layer.TiledLayerUtil import TiledLayerUtil
; from org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil import LayerPartialCellPositionsUtil
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory import DropCellPositionHistory
; from org.allbinary.string.CommonStrings import CommonStrings

