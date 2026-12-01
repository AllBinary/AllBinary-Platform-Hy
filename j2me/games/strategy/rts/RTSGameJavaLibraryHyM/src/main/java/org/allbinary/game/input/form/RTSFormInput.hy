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
; package org.allbinary.game.input.form
(import __future__ [annotations])
(defclass RTSFormInput []
  (defn _init_fields [self]
    (import org.allbinary.game.identification.GroupCommonFactory [GroupCommonFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.groupCommonFactory (GroupCommonFactory.getInstance))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    (setv self.newUnconstructedRTSLayerInterfaceArray (* [None] 7))
    (when (not-in "groupInterfaceArray" (vars self))
      (setv self.groupInterfaceArray None))
    (setv self.selectedGeographicCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (when (not-in "stickyItemSelected" (vars self))
      (setv self.stickyItemSelected False))
    (when (not-in "selectedStickyItemIndex" (vars self))
      (setv self.selectedStickyItemIndex 0))
    (setv self.selectedStickyItem (ABCustomItem.getNullInstance))
    None)
  (defn __init__ [self groupInterfaceArray]
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (__class__._init_fields self)
    (setv size (len self.newUnconstructedRTSLayerInterfaceArray))
    (for [index (range 0 size)]
      (setv (get self.newUnconstructedRTSLayerInterfaceArray index) (CollidableDestroyableDamageableLayer.getNullInstance)))
    (setv self.groupInterfaceArray groupInterfaceArray)
    (self.hashtable.put (. (DirectionFactory.getInstance) NAME) (. (DirectionFactory.getInstance) DOWN))
    (when (is-not groupInterfaceArray None)
      (self.hashtable.put self.groupCommonFactory.ID groupInterfaceArray))
    None)
  (defn setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    None)
  (defn processAtPoint [self associatedRtsLayer rtsPlayerLayerInterface layerManager point]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv index (self.getIndexAt rtsPlayerLayerInterface point))
    (when (< index 0)
      (return))
    (setv scrollSelectionForm (rtsPlayerLayerInterface.getCurrentScrollSelectionForm))
    (setv item (scrollSelectionForm.get index))
    (when (is item None)
      (return))
    (self.processGameSpecific associatedRtsLayer rtsPlayerLayerInterface layerManager item index)
    None)
  (defn process [self layerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (self.setAllBinaryGameLayerManager layerManager)
    None)
  (defn processGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item index]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn processSticky [self associatedRtsLayer rtsPlayerLayerInterface layerManager point]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv index (self.getIndexAt rtsPlayerLayerInterface point))
    (when (< index 0)
      (return False))
    (setv scrollSelectionForm (rtsPlayerLayerInterface.getCurrentScrollSelectionForm))
    (setv item (scrollSelectionForm.get index))
    (when (is item None)
      (return False))
    (self.processStickyGameSpecific associatedRtsLayer rtsPlayerLayerInterface layerManager item index)
    (return True))
  (defn processStickyGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item index]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn getItemAt [self rtsPlayerLayerInterface point]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.logUtil.putF (str (. (StringMaker) (append "Point: ") (append (. (StringUtil.getInstance) (toString point))))) self "getItemAt")
    (setv scrollSelectionForm (rtsPlayerLayerInterface.getCurrentScrollSelectionForm))
    (return (scrollSelectionForm.getSelectedItem point)))
  (defn getIndexAt [self rtsPlayerLayerInterface point]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.logUtil.putF (str (. (StringMaker) (append "Point: ") (append (. (StringUtil.getInstance) (toString point))))) self "getItemAt")
    (setv scrollSelectionForm (rtsPlayerLayerInterface.getCurrentScrollSelectionForm))
    (return (scrollSelectionForm.getSelectedIndexForPoint point)))
  (defn getInstance [self layerManager aItem geographicMapCellPosition]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem [LayerInterfaceFactoryImageItem])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.layer.LayerInterfaceFactoryInterface [LayerInterfaceFactoryInterface])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv item aItem)
    (setv layerInterfaceFactoryInterface (item.getLayerInterfaceFactoryInterface))
    (setv cellPoint (geographicMapCellPosition.getPoint))
    (when (is-not layerInterfaceFactoryInterface None)
      (self.hashtable.put AllBinaryGameLayerManager.ID layerManager)
      (return (layerInterfaceFactoryInterface.getNextInstance (self.getHashtable) (cellPoint.getX) (cellPoint.getY) (cellPoint.getZ))))
    (return (CollidableDestroyableDamageableLayer.getNullInstance)))
  (defn getSelectedGeographicCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return self.selectedGeographicCellPosition))
  (defn setSelectedGeographicCellPosition [self selectedGeographicCellPosition]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (self.logUtil.putF (str (. (StringMaker) (append "Selected GeographicMapCellPosition: ") (append (str selectedGeographicCellPosition)))) self "setSelectedGeographicCellPosition")
    (setv self.selectedGeographicCellPosition selectedGeographicCellPosition)
    None)
  (defn isStickyItemSelected [self]
    (return self.stickyItemSelected))
  (defn setStickyItemSelected [self stickyItemSelected]
    (setv self.stickyItemSelected stickyItemSelected)
    None)
  (defn getSelectedStickyItem [self]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return self.selectedStickyItem))
  (defn setSelectedStickyItem [self selectedStickyItem]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv self.selectedStickyItem selectedStickyItem)
    None)
  (defn getSelectedStickyItemIndex [self]
    (return self.selectedStickyItemIndex))
  (defn setSelectedStickyItemIndex [self selectedStickyItemIndex]
    (setv self.selectedStickyItemIndex selectedStickyItemIndex)
    None)
  (defn getHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return self.hashtable)))

; from org.allbinary.game.identification.GroupCommonFactory import GroupCommonFactory
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem import LayerInterfaceFactoryImageItem
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.layer.LayerInterfaceFactoryInterface import LayerInterfaceFactoryInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
; from org.allbinary.util.ABHashtable import ABHashtable

