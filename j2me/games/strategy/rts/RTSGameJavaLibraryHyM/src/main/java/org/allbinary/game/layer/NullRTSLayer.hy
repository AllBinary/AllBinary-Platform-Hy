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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
(import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
(defclass [java_inherited_overloads] NullRTSLayer [#* (java_bases NullPathFindingLayer RTSPlayerLayerInterface)]
  (setv #^ NullRTSLayer NULL_RTS_LAYER None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn getName [self]
    (raise (RuntimeError)))
  (defn processInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (raise (RuntimeError)))
  (defn initInputProcessors [self]
    (raise (RuntimeError)))
  (defn getGameNotificationHud [self]
    (import org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud [GameNotificationHud])
    (raise (RuntimeError)))
  (defn getCurrentScrollSelectionForm [self]
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (raise (RuntimeError)))
  (defn setCurrentScrollSelectionForm [self #^ ScrollSelectionForm currentScrollSelectionForm]
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (raise (RuntimeError)))
  (defn getBuildingScrollSelectionForm [self]
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (raise (RuntimeError)))
  (defn getPlayerGameInput [self]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (raise (RuntimeError)))
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (raise (RuntimeError)))
  (defn onDestroyed [self #^ DestroyedEvent destroyedEvent]
    (import org.allbinary.game.combat.destroy.event.DestroyedEvent [DestroyedEvent])
    (raise (RuntimeError)))
  (defn processTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (raise (RuntimeError)))
  (defn getCapital [self]
    (import org.allbinary.game.layer.capital.Capital [Capital])
    (raise (RuntimeError)))
  (defn getRTSFormInput [self]
    (import org.allbinary.game.input.form.NullRTSFormInputFactory [NullRTSFormInputFactory])
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (return (NullRTSFormInputFactory.getInstance)))
  (defn add [self #^ Sound sound]
    (import org.allbinary.media.audio.Sound [Sound])
    (raise (RuntimeError)))
  (defn getPlayerOwnedRTSLayers [self]
    (raise (RuntimeError)))
  (defn implmentsArtificialIntelligenceCompositeInterface [self]
    (raise (RuntimeError))))

; from org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud import GameNotificationHud
; from org.allbinary.game.combat.destroy.event.DestroyedEvent import DestroyedEvent
; from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
; from org.allbinary.game.input.form.NullRTSFormInputFactory import NullRTSFormInputFactory
; from org.allbinary.game.input.form.RTSFormInput import RTSFormInput
; from org.allbinary.game.layer.capital.Capital import Capital
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.media.audio.Sound import Sound
(defn _NullRTSLayer_NULL_RTS_LAYER []
  (return (NullRTSLayer)))

(lazy_static NullRTSLayer "NULL_RTS_LAYER" _NullRTSLayer_NULL_RTS_LAYER)

