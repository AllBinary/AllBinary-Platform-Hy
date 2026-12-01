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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.visitor.Visitor [Visitor])
(defclass [java_inherited_overloads] SelectAdvancedRTSLayerVisitor [Visitor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "selectedRTSLayersPlayerGameInput" None))
    None)
  (defn _init_fields [self]
    (when (not-in "selectedRTSLayersPlayerGameInput" (vars self))
      (setv self.selectedRTSLayersPlayerGameInput None))
    None)
  (defn __init__ [self selectedRTSLayersPlayerGameInput]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.selectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
    None)
  (defn visit [self anyType]
    (import org.allbinary.game.input.form.AssignWaypointsUtil [AssignWaypointsUtil])
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.building.BuildingLayer [BuildingLayer])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.game.layer.unit.UnitLayer [UnitLayer])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv selectedLayer anyType)
    (when (and (!= selectedLayer (CollidableDestroyableDamageableLayer.getNullInstance)) (= (selectedLayer.getType) (BuildingLayer.getStaticType)))
      (setv rtsGameLayer selectedLayer)
      (setv assignWaypointsUtil (AssignWaypointsUtil.getInstance))
      (setv list_ (self.selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList))
      (setv currentRTSLayer None)
      (setv unitLayer None)
      (for [index (range (- (list_.size) 1) (- 0 1) (- 1))]
        (setv currentRTSLayer (list_.get index))
        (when (= (currentRTSLayer.getType) (UnitLayer.getStaticType))
          (setv unitLayer currentRTSLayer)
          (unitLayer.setParentLayer rtsGameLayer)
          (assignWaypointsUtil.set unitLayer rtsGameLayer))))
    (return (. (NullUtil.getInstance) NULL_OBJECT))))

; from org.allbinary.game.input.form.AssignWaypointsUtil import AssignWaypointsUtil
; from org.allbinary.game.layer.AdvancedRTSGameLayer import AdvancedRTSGameLayer
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.building.BuildingLayer import BuildingLayer
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.game.layer.unit.UnitLayer import UnitLayer
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList

