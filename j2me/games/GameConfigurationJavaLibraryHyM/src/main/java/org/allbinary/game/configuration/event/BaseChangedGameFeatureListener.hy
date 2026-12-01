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
; package org.allbinary.game.configuration.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import org.allbinary.game.configuration.event.GameFeatureListenerInterface [GameFeatureListenerInterface])
(defclass BaseChangedGameFeatureListener [GameFeatureListenerInterface]
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.feature.GameFeatureUtil [GameFeatureUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.gameFeatureUtil (GameFeatureUtil.getInstance))
    (setv self.list_ (BasicArrayListD))
    (setv self.changed True)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn onEvent [self eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (ForcedLogUtil.log (. (CommonStrings.getInstance) NOT_IMPLEMENTED) self)
    None)
  (defn onGameFeatureChange [self gameFeatureEvent]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append self.gameFeatureUtil.GAME_FEATURE_CHANGED) (append (gameFeatureEvent.getWhatChanged)))) self self.gameFeatureUtil.ON_GAME_FEATURE_CHANGE)
    (self.list_.add (gameFeatureEvent.getGameOption))
    (self.setChanged True)
    None)
  (defn add [self gameFeature]
    (import org.allbinary.game.configuration.feature.Feature [Feature])
    (self.list_.add gameFeature)
    None)
  (defn remove [self gameFeature]
    (import org.allbinary.game.configuration.feature.Feature [Feature])
    (self.list_.remove gameFeature)
    None)
  (defn setChanged [self initialized]
    (setv self.changed initialized)
    (when (not (java_predicate self "isChanged"))
      (self.list_.clear))
    None)
  (defn isChangedFeature [self gameFeature]
    (import org.allbinary.game.configuration.feature.Feature [Feature])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv isChanged (self.list_.contains gameFeature))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "GameFeature: ")
    (stringBuffer.append (. (StringUtil.getInstance) (toString gameFeature)))
    (stringBuffer.append " isFeature: ")
    (stringBuffer.appendboolean (. (Features.getInstance) (isFeature gameFeature)))
    (stringBuffer.append " isChanged: ")
    (stringBuffer.appendboolean isChanged)
    (self.logUtil.putF (str stringBuffer) self "isChanged")
    (return isChanged))
  (defn isChanged [self]
    (return self.changed)))

; from org.allbinary.game.configuration.feature.Feature import Feature
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureUtil import GameFeatureUtil
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

