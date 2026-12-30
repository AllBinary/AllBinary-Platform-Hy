;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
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
; package org.allbinary.game.configuration.feature
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass Features []
  (setv #^ object SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "list_" (vars self))
      (setv self.list_ None))
    (when (not-in "defaultList" (vars self))
      (setv self.defaultList None))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is Features.SINGLETON (. (NullUtil.getInstance) NULL_OBJECT))
      (setv Features.SINGLETON (Features)))
    (return Features.SINGLETON))
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.list_ (BasicArrayListD))
    (setv self.defaultList (BasicArrayListD))
    (self.init)
    None)
  (defn addDefault [self #^ Feature gameFeature]
    (self.add gameFeature)
    (when (not (self.defaultList.contains gameFeature))
      (self.defaultList.add gameFeature))
    None)
  (defn add [self #^ Feature gameFeature]
    (import org.allbinary.game.configuration.event.GameFeatureEvent [GameFeatureEvent])
    (import org.allbinary.game.configuration.event.GameFeatureEventHandler [GameFeatureEventHandler])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (when (not (self.list_.contains gameFeature))
      (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (append (str gameFeature)))) self self.commonStrings.ADD)
      (self.list_.add gameFeature)
      (. (GameFeatureEventHandler.getInstance) (fireEvent (GameFeatureEvent gameFeature (str gameFeature)))))
    None)
  (defn removeDefault [self #^ Feature gameFeature]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (append (str gameFeature)))) self "removeDefault")
    (self.remove gameFeature)
    (self.defaultList.remove gameFeature)
    None)
  (defn remove [self #^ Feature gameFeature]
    (import org.allbinary.game.configuration.event.GameFeatureEvent [GameFeatureEvent])
    (import org.allbinary.game.configuration.event.GameFeatureEventHandler [GameFeatureEventHandler])
    (when (self.list_.contains gameFeature)
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.REMOVE)
      (self.list_.remove gameFeature)
      (. (GameFeatureEventHandler.getInstance) (fireEvent (GameFeatureEvent gameFeature (str gameFeature)))))
    None)
  (defn init [self]
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.game.configuration.feature.SensorFeatureFactory [SensorFeatureFactory])
    (import org.allbinary.game.configuration.feature.TouchFeatureFactory [TouchFeatureFactory])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (try
      (setv gameFeatureFactory (GameFeatureFactory.getInstance))
      (setv inputFeatureFactory (InputFeatureFactory.getInstance))
      (setv sensorFeatureFactory (SensorFeatureFactory.getInstance))
      (setv touchFeatureFactory (TouchFeatureFactory.getInstance))
      (self.addDefault gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
      (self.addDefault gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
      (self.addDefault gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
      (self.addDefault gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
      (self.addDefault inputFeatureFactory.MULTI_KEY_PRESS)
      (self.addDefault inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
      (self.addDefault gameFeatureFactory.SCREEN_SHAKE)
      (self.addDefault gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
      (setv operatingSystemInterface (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
      (if (java_predicate operatingSystemInterface "isOverScan")
        (do
          (self.addDefault sensorFeatureFactory.NO_ORIENTATION)
          (self.addDefault touchFeatureFactory.HIDE_SCREEN_BUTTONS))
        (do
          (self.addDefault sensorFeatureFactory.ORIENTATION_SENSORS)
          (self.addDefault touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)))
      (self.addDefault touchFeatureFactory.TOUCH_ENABLED)
      (self.addDefault (. (MainFeatureFactory.getInstance) FULL_SCREEN))
      (self.addDefault (. (MainFeatureFactory.getInstance) LOAD_ONDEMAND))
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.commonStrings.INIT e)))
    None)
  (defn isDefault [self #^ Feature gameFeature]
    (return (self.defaultList.contains gameFeature)))
  (defn isFeature [self #^ Feature gameFeature]
    (return (self.list_.contains gameFeature)))
  (defn toggle [self #^ Feature gameFeature]
    (if (self.isFeature gameFeature)
      (self.remove gameFeature)
      (self.add gameFeature))
    None))

; from org.allbinary.game.configuration.event.GameFeatureEvent import GameFeatureEvent
; from org.allbinary.game.configuration.event.GameFeatureEventHandler import GameFeatureEventHandler
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _Features_SINGLETON []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static Features "SINGLETON" _Features_SINGLETON)

