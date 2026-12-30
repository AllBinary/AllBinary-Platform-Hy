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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
(defclass [java_inherited_overloads] TechRTSFormInput [RTSFormInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "EVENT" None))
    (. (vars self) (setdefault "noMoneyGameNotificationEvent" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (setv self.EVENT (AllBinaryEventObject self))
    (when (not-in "noMoneyGameNotificationEvent" (vars self))
      (setv self.noMoneyGameNotificationEvent None))
    None)
  (defn __init__ [self #^ (get list Group) groupInterface]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.RTSGameStrings [RTSGameStrings])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (. (super) (__init__ groupInterface))
    (__class__._init_fields self)
    (setv basicColorFactory (BasicColorFactory.getInstance))
    (setv self.noMoneyGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) NO_MONEY) (. (SmallIntegerSingletonFactory.getInstance) (getAt 2)) basicColorFactory.WHITE (. (BooleanFactory.getInstance) FALSE)))
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (java_super_call (super) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)
    (setv geographicMapCompositeInterface allBinaryGameLayerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (self.noMoneyGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    None)
  (defn processGameSpecific [self #^ CollidableDestroyableDamageableLayer associatedRtsLayer #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ ABCustomItem item #^ int itemIndex]
    (import org.allbinary.game.layer.RTSInterface [RTSInterface])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.TechnologyRTSInterfaceImageItem [TechnologyRTSInterfaceImageItem])
    (import org.allbinary.game.layer.capital.Capital [Capital])
    (import org.allbinary.game.rts.technology.event.TechEventHandler [TechEventHandler])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.media.audio.BuildingSound [BuildingSound])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (java_super_call (super) "process" layerManager)
    (setv commonStrings (CommonStrings.getInstance))
    (setv stringMaker (StringMaker))
    (setv technologyRTSInterfaceImageItem item)
    (setv rtsInterface (technologyRTSInterfaceImageItem.getRtsInterface))
    (self.logUtil.putF (str (. (stringMaker.append "isUpgradeable: ") (appendboolean (java_predicate rtsInterface "isUpgradeable")))) self commonStrings.PROCESS)
    (when (java_predicate rtsInterface "isUpgradeable")
      (setv cost (rtsInterface.getUpgradeCost))
      (setv capital (rtsPlayerLayerInterface.getCapital))
      (stringMaker.delete 0 (stringMaker.length))
      (self.logUtil.putF (str (. (stringMaker.appendint cost) (append "<=") (appendint (int (capital.getTotalMoney))))) self commonStrings.PROCESS)
      (if (<= cost (capital.getTotalMoney))
        (do
          (rtsPlayerLayerInterface.add (BuildingSound.getInstance))
          (capital.removeMoney cost)
          (rtsInterface.upgrade)
          (technologyRTSInterfaceImageItem.update)
          (. (TechEventHandler.getInstance) (fireEvent self.EVENT)))
        (do
          (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
          (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
            (. (GameNotificationEventHandler.getInstance) (fireEvent self.noMoneyGameNotificationEvent))))))
    None))

; from org.allbinary.game.layer.RTSGameStrings import RTSGameStrings
; from org.allbinary.game.layer.RTSInterface import RTSInterface
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.layer.TechnologyRTSInterfaceImageItem import TechnologyRTSInterfaceImageItem
; from org.allbinary.game.layer.capital.Capital import Capital
; from org.allbinary.game.rts.technology.event.TechEventHandler import TechEventHandler
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.media.audio.BuildingSound import BuildingSound
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.hud.event.GameNotificationEvent import GameNotificationEvent
; from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.audio.ErrorSound import ErrorSound
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface

