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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.visitor.Visitor [Visitor])
(defclass [java_inherited_overloads] SelectAdvancedRTSLayerVisitor [Visitor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "selectedRTSLayersPlayerGameInput" None))
    None)
  (defn _init_fields [self]
    (when (not-in "selectedRTSLayersPlayerGameInput" (vars self))
      (setv self.selectedRTSLayersPlayerGameInput None))
    None)
  (defn __init__ [self #^ SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.selectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
    None)
  (defn visit [self #^ object anyType]
    (import org.allbinary.game.input.form.AssignWaypointsUtil [AssignWaypointsUtil])
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.building.BuildingLayer [BuildingLayer])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.game.layer.unit.UnitLayer [UnitLayer])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv selectedLayer anyType)
    (when (and (is-not selectedLayer (CollidableDestroyableDamageableLayer.getNullInstance)) (= (selectedLayer.getType) (BuildingLayer.getStaticType)))
      (setv rtsGameLayer selectedLayer)
      (setv assignWaypointsUtil (AssignWaypointsUtil.getInstance))
      (setv list_ (self.selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList))
      (setv currentRTSLayer None)
      (setv unitLayer None)
      (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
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

