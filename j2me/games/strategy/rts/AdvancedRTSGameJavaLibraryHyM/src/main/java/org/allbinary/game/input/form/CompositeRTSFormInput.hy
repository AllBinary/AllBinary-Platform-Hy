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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
(defclass [java_inherited_overloads] CompositeRTSFormInput [RTSFormInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "rtsFormInputArray" None))
    (. (vars self) (setdefault "itemIndex" None))
    (. (vars self) (setdefault "isPrimaryWaypointCreator" False))
    None)
  (defn _init_fields [self]
    (when (not-in "rtsFormInputArray" (vars self))
      (setv self.rtsFormInputArray None))
    (when (not-in "itemIndex" (vars self))
      (setv self.itemIndex None))
    (when (not-in "isPrimaryWaypointCreator" (vars self))
      (setv self.isPrimaryWaypointCreator False))
    None)
  (defn __init__ [self #^ (get list Group) groupInterface #^ bool isPrimaryWaypointCreator #^ (get list int) itemIndex]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.form.WaypointRTSFormInput [WaypointRTSFormInput])
    (import org.allbinary.game.input.form.UnitRTSFormInput [UnitRTSFormInput])
    (import org.allbinary.game.identification.Group [Group])
    (. (super) (__init__ groupInterface))
    (__class__._init_fields self)
    (setv self.itemIndex itemIndex)
    (setv self.isPrimaryWaypointCreator isPrimaryWaypointCreator)
    (setv self.rtsFormInputArray (* [None] 2))
    (self.rtsFormInputArray.__setitem__ 0 (WaypointRTSFormInput self.groupInterfaceArray isPrimaryWaypointCreator))
    (self.rtsFormInputArray.__setitem__ 1 (UnitRTSFormInput self.groupInterfaceArray))
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (java_super_call (super) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)
    (setv geographicMapCompositeInterface allBinaryGameLayerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv size (len self.rtsFormInputArray))
    (for [index (range 0 size)]
      (. (get self.rtsFormInputArray index) (setAllBinaryGameLayerManager allBinaryGameLayerManager)))
    None)
  (defn processAtPoint [self #^ CollidableDestroyableDamageableLayer associatedRtsLayer #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ GPoint point]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv scrollSelectionForm (rtsPlayerLayerInterface.getCurrentScrollSelectionForm))
    (setv index (scrollSelectionForm.getSelectedIndexForPoint point))
    (cond
      (and (java_predicate self "isStickyItemSelected") (is associatedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
        (when (<= (self.getSelectedStickyItemIndex) (get self.itemIndex 0))
          (. (get self.rtsFormInputArray 0) (processAtPoint associatedRtsLayer rtsPlayerLayerInterface layerManager point)))
      (> index (get self.itemIndex 0))
        (. (get self.rtsFormInputArray 1) (processAtPoint associatedRtsLayer rtsPlayerLayerInterface layerManager point)))
    None)
  (defn processGameSpecific [self #^ CollidableDestroyableDamageableLayer associatedRtsLayer #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ ABCustomItem item #^ int index]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) INDEX_LABEL)) None) _js "null") (str index) " > " (str (get self.itemIndex 0))) self commonStrings.PROCESS)
    (cond
      (and (java_predicate self "isStickyItemSelected") (is associatedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
        (when (<= (self.getSelectedStickyItemIndex) (get self.itemIndex 0))
          (. (get self.rtsFormInputArray 0) (processGameSpecific associatedRtsLayer rtsPlayerLayerInterface layerManager item index)))
      (> index (get self.itemIndex 0))
        (. (get self.rtsFormInputArray 1) (processGameSpecific associatedRtsLayer rtsPlayerLayerInterface layerManager item index)))
    None)
  (defn processSticky [self #^ CollidableDestroyableDamageableLayer associatedRtsLayer #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ GPoint point]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (return (. (get self.rtsFormInputArray 0) (processSticky associatedRtsLayer rtsPlayerLayerInterface layerManager point))))
  (defn processStickyGameSpecific [self #^ CollidableDestroyableDamageableLayer associatedRtsLayer #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ ABCustomItem item #^ int index]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (. (get self.rtsFormInputArray 0) (processStickyGameSpecific associatedRtsLayer rtsPlayerLayerInterface layerManager item index))
    None)
  (defn getSelectedStickyItemIndex [self]
    (return (. (get self.rtsFormInputArray 0) (getSelectedStickyItemIndex))))
  (defn isStickyItemSelected [self]
    (return (java_predicate (get self.rtsFormInputArray 0) "isStickyItemSelected")))
  (defn setStickyItemSelected [self #^ bool stickyItemSelected]
    (. (get self.rtsFormInputArray 0) (setStickyItemSelected stickyItemSelected))
    None)
  (defn getSelectedStickyItem [self]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (. (get self.rtsFormInputArray 0) (getSelectedStickyItem))))
  (defn setSelectedStickyItem [self #^ ABCustomItem selectedStickyItem]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (. (get self.rtsFormInputArray 0) (setSelectedStickyItem selectedStickyItem))
    None))

; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.string.CommonLabels import CommonLabels

