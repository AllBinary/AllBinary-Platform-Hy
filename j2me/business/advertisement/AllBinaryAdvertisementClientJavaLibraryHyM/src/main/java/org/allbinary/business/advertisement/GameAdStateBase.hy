; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.business.advertisement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass GameAdStateBase []
  (defn _init_fields [self]
    (when (not-in "adConfigurationP" (vars self))
      (setv self.adConfigurationP None))
    (setv self.advertisementsP (Advertisements))
    (when (not-in "okayToShowAdsP" (vars self))
      (setv self.okayToShowAdsP False))
    None)
  (defn __init__ [self #^ AdConfiguration adConfiguration]
    (__class__._init_fields self)
    (setv self.adConfigurationP adConfiguration)
    None)
  (defn initViewArray [self #^ (get list object) viewArray]
    None)
  (defn onStart [self #^ object anyType]
    (self.init)
    None)
  (defn init [self]
    None)
  (defn isShowingAtLocation [self #^ int location]
    (return False))
  (defn isShowingAt [self]
    (return False))
  (defn show [self]
    None)
  (defn hide [self]
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn processAdState [self #^ GameState gameState #^ GameType gameType]
    (import org.allbinary.game.GameType [GameType])
    (import org.allbinary.game.state.GameState [GameState])
    None)
  (defn processPageAdState [self]
    None)
  (defn playingAdState [self]
    None)
  (defn playingAdStateWH [self #^ int width #^ int height]
    None)
  (defn notPlayingAdState [self]
    None)
  (defn setGameIsReady [self #^ bool gameIsReady]
    None)
  (defn isGameIsReady [self]
    (return False))
  (defn getAdvertisements [self]
    (return self.advertisementsP))
  (defn getAdConfiguration [self]
    (return self.adConfigurationP))
  (defn isOkayToShowPageAd [self]
    (return False))
  (defn setOkayToShowAds [self #^ bool okayToShowAds]
    (setv self.okayToShowAdsP okayToShowAds)
    None)
  (defn isOkayToShowAds [self]
    (return self.okayToShowAdsP))
  (defn isEnabled [self]
    (return False)))

; from org.allbinary.game.GameType import GameType
; from org.allbinary.game.state.GameState import GameState
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
(import org.allbinary.business.advertisement.Advertisements [Advertisements])

