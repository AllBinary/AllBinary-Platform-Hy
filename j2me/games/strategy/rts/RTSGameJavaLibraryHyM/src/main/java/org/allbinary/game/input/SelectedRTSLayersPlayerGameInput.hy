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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
(defclass [java_inherited_overloads] SelectedRTSLayersPlayerGameInput [PlayerGameInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "inputProcessorArray" None))
    (. (vars self) (setdefault "list_" None))
    (. (vars self) (setdefault "isSingleKeyProcessing" False))
    (. (vars self) (setdefault "selectedRTSLayersList" None))
    (. (vars self) (setdefault "preSelectedRTSLayersList" None))
    (. (vars self) (setdefault "paintSelectedRTSLayersList" None))
    (. (vars self) (setdefault "rtsPlayerLayerInterface" None))
    (. (vars self) (setdefault "selectRTSLayerVisitorInterface" None))
    (. (vars self) (setdefault "upgradeGameNotificationEvent" None))
    (. (vars self) (setdefault "noMoneyGameNotificationEvent" None))
    (. (vars self) (setdefault "downgradeGameNotificationEvent" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (setv self.inputProcessorArray (* [None] (. (InputFactory.getInstance) MAX)))
    (when (not-in "list_" (vars self))
      (setv self.list_ None))
    (setv self.isSingleKeyProcessing (or (. (Features.getInstance) (isFeature (. (InputFeatureFactory.getInstance) SINGLE_KEY_REPEAT_PRESS))) (. (Features.getInstance) (isFeature (. (InputFeatureFactory.getInstance) SINGLE_KEY_PRESS)))))
    (setv self.selectedRTSLayersList (BasicArrayListD))
    (setv self.preSelectedRTSLayersList (BasicArrayListD))
    (setv self.paintSelectedRTSLayersList (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    (when (not-in "rtsPlayerLayerInterface" (vars self))
      (setv self.rtsPlayerLayerInterface None))
    (when (not-in "selectRTSLayerVisitorInterface" (vars self))
      (setv self.selectRTSLayerVisitorInterface None))
    (when (not-in "upgradeGameNotificationEvent" (vars self))
      (setv self.upgradeGameNotificationEvent None))
    (when (not-in "noMoneyGameNotificationEvent" (vars self))
      (setv self.noMoneyGameNotificationEvent None))
    (when (not-in "downgradeGameNotificationEvent" (vars self))
      (setv self.downgradeGameNotificationEvent None))
    None)
  (defn __init__ [self #^ RTSLayerInfoPaintable towerInfoPaintable #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ BasicArrayList list_ #^ int playerInputId #^ SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.RTSGameStrings [RTSGameStrings])
    (import org.allbinary.game.layer.RTSLayerInfoPaintable [RTSLayerInfoPaintable])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (. (super) (__init__ list_ (BasicArrayListD) playerInputId))
    (__class__._init_fields self)
    (self.initInputProcessors)
    (setv self.rtsPlayerLayerInterface rtsPlayerLayerInterface)
    (setv self.list_ list_)
    (setv self.selectRTSLayerVisitorInterface (selectRTSLayerVisitorFactoryInterface.create self))
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv basicColorFactory (BasicColorFactory.getInstance))
    (setv self.upgradeGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) UPGRADE) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (setv self.noMoneyGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) NO_MONEY) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (setv self.downgradeGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) DOWNGRADE) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (setv geographicMapCompositeInterface allBinaryGameLayerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (self.upgradeGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.noMoneyGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.downgradeGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    None)
  (defn isSelected [self #^ RTSLayer rtsLayer]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (if (self.selectedRTSLayersList.contains rtsLayer)
      (return True)
      (return False))
    None)
  (defn upgrade [self]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.capital.Capital [Capital])
    (import org.allbinary.media.audio.UpgradeSound [UpgradeSound])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (setv anyChanged False)
    (for [index (range (if (and (<= (setx _jw (- (self.selectedRTSLayersList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv rtsLayer (self.selectedRTSLayersList.get index))
      (when (java_predicate rtsLayer "isUpgradeable")
        (setv capital (self.rtsPlayerLayerInterface.getCapital))
        (setv upgradeCost (rtsLayer.getUpgradeCost))
        (if (<= upgradeCost (capital.getTotalMoney))
          (do
            (setv anyChanged True)
            (self.rtsPlayerLayerInterface.add (UpgradeSound.getInstance))
            (rtsLayer.upgrade)
            (capital.removeMoney upgradeCost)
            (when (not (self.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
              (. (GameNotificationEventHandler.getInstance) (fireEvent self.upgradeGameNotificationEvent))))
          (do
            (self.rtsPlayerLayerInterface.add (ErrorSound.getInstance))
            (when (not (self.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
              (. (GameNotificationEventHandler.getInstance) (fireEvent self.noMoneyGameNotificationEvent)))))))
    (when anyChanged
      (setv rtsPlayerGameInput (self.rtsPlayerLayerInterface.getPlayerGameInput))
      (rtsPlayerGameInput.updatePaintable))
    None)
  (defn downgrade [self]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.capital.Capital [Capital])
    (import org.allbinary.media.audio.DowngradeSound [DowngradeSound])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (setv anyChanged False)
    (setv index (self.selectedRTSLayersList.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv rtsLayer (self.selectedRTSLayersList.get index))
      (when (java_predicate rtsLayer "isDowngradeable")
        (setv anyChanged True)
        (self.rtsPlayerLayerInterface.add (DowngradeSound.getInstance))
        (setv downgradeCost (rtsLayer.getDowngradeCost))
        (rtsLayer.downgrade)
        (setv capital (self.rtsPlayerLayerInterface.getCapital))
        (capital.addMoney downgradeCost)
        (when (not (self.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.downgradeGameNotificationEvent)))))
    (when anyChanged
      (setv rtsPlayerGameInput (self.rtsPlayerLayerInterface.getPlayerGameInput))
      (rtsPlayerGameInput.updatePaintable))
    None)
  (defn initInputProcessors [self]
    (import org.allbinary.game.input.SelectedRTSLayersPlayerUpgradeGameInputProcessor [SelectedRTSLayersPlayerUpgradeGameInputProcessor])
    (import org.allbinary.game.input.SelectedRTSLayersPlayerDowngradeGameInputProcessor [SelectedRTSLayersPlayerDowngradeGameInputProcessor])
    (import org.allbinary.game.input.GameInputProcessorUtil [GameInputProcessorUtil])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (self.inputProcessorArray.__setitem__ Canvas.KEY_NUM1 (SelectedRTSLayersPlayerUpgradeGameInputProcessor self))
    (self.inputProcessorArray.__setitem__ Canvas.KEY_NUM3 (SelectedRTSLayersPlayerDowngradeGameInputProcessor self))
    (GameInputProcessorUtil.init self.inputProcessorArray)
    None)
  (defn processInputKey [self #^ int key]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (when (is-not self.selectedRTSLayersList None)
      (. (get self.inputProcessorArray key) (processEvent (AllBinaryGameLayerManager.getNullInstance) GameKeyEvent.NONE)))
    None)
  (defn processInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (try
      (setv size (self.list_.size))
      (setv key 0)
      (for [index (range 0 size)]
        (setv gameKeyEvent (self.list_.get index))
        (setv key (gameKeyEvent.getKey))
        (self.processInputKey key))
      (if self.isSingleKeyProcessing
        (self.clear)
        (self.update))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.PROCESS_INPUT e)))
    None)
  (defn getSelectedBasicArrayList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.selectedRTSLayersList))
  (defn addSelectedRTSLayer [self #^ RTSLayer selectedLayer]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv self.paintSelectedRTSLayersList (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    (if (is selectedLayer (CollidableDestroyableDamageableLayer.getNullInstance))
      (do
        (self.deselectAll)
        (self.selectedRTSLayersList.clear))
      (when (not (self.selectedRTSLayersList.contains selectedLayer))
        (self.selectedRTSLayersList.add selectedLayer)))
    (setv self.paintSelectedRTSLayersList self.selectedRTSLayersList)
    None)
  (defn setSelectedRTSLayer [self #^ CollidableDestroyableDamageableLayer selectedLayer]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Selected Layer: ")
    (when (is-not selectedLayer None)
      (stringBuffer.append (selectedLayer.getName)))
    (self.logUtil.putF (str stringBuffer) self "setSelectedRTSLayer")
    (setv self.paintSelectedRTSLayersList (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    (self.selectRTSLayerVisitorInterface.visit selectedLayer)
    (self.deselectAll)
    (when (> (self.selectedRTSLayersList.size) 0)
      (. (self.getPreSelectedRTSLayersList) (clear))
      (setv tempList (self.getPreSelectedRTSLayersList))
      (setv self.preSelectedRTSLayersList self.selectedRTSLayersList)
      (setv self.selectedRTSLayersList tempList)
      (self.logUtil.putF (str (. (StringMaker) (append "Preselected: ") (append (str self.preSelectedRTSLayersList)))) self "setSelectedRTSLayer"))
    (when (is-not selectedLayer (CollidableDestroyableDamageableLayer.getNullInstance))
      (self.selectedRTSLayersList.add selectedLayer))
    (setv self.paintSelectedRTSLayersList self.selectedRTSLayersList)
    None)
  (defn getLastSelectedRtsLayer [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (if (java_predicate self "isAnyRTSLayerSelected")
      (return (self.selectedRTSLayersList.get (if (and (<= (setx _jw (- (self.selectedRTSLayersList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (return (CollidableDestroyableDamageableLayer.getNullInstance)))
    None)
  (defn selectAllPreselected [self]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Select all Preselected: ")
    (stringBuffer.append (str self.preSelectedRTSLayersList))
    (self.logUtil.putF (str stringBuffer) self "selectAllPreselected")
    (for [index (range (if (and (<= (setx _jw (- (self.preSelectedRTSLayersList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv rtsLayer (self.preSelectedRTSLayersList.get index))
      (rtsLayer.select))
    None)
  (defn deselectAllPreselected [self]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Deselect all Preselected: ")
    (stringBuffer.append (str self.preSelectedRTSLayersList))
    (self.logUtil.putF (str stringBuffer) self "deselectAllPreselected")
    (for [index (range (if (and (<= (setx _jw (- (self.preSelectedRTSLayersList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv rtsLayer (self.preSelectedRTSLayersList.get index))
      (rtsLayer.deselect))
    (self.preSelectedRTSLayersList.clear)
    None)
  (defn deselectAll [self]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (for [index (range (if (and (<= (setx _jw (- (self.selectedRTSLayersList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv rtsLayer (self.selectedRTSLayersList.get index))
      (rtsLayer.deselect))
    None)
  (defn isAnyRTSLayerSelected [self]
    (when (= (self.selectedRTSLayersList.size) 0)
      (return False))
    (return True))
  (defn getPaintSelectedRTSLayersList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.paintSelectedRTSLayersList))
  (defn getPreSelectedRTSLayersList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.preSelectedRTSLayersList)))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.layer.RTSGameStrings import RTSGameStrings
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.RTSLayerInfoPaintable import RTSLayerInfoPaintable
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.layer.capital.Capital import Capital
; from org.allbinary.media.audio.DowngradeSound import DowngradeSound
; from org.allbinary.media.audio.UpgradeSound import UpgradeSound
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.hud.event.GameNotificationEvent import GameNotificationEvent
; from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.util.visitor.Visitor import Visitor
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.media.audio.ErrorSound import ErrorSound
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
(import org.allbinary.game.input.InputFactory [InputFactory])

