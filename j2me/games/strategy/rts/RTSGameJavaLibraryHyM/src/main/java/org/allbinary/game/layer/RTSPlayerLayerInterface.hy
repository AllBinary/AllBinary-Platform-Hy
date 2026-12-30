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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHudCompositeInterface [GameNotificationHudCompositeInterface])
(import org.allbinary.game.input.BuildMenuCompositeInterface [BuildMenuCompositeInterface])
(import org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface [DestroyedEventListenerInterface])
(import org.allbinary.game.input.PlayerGameInputCompositeInterface [PlayerGameInputCompositeInterface])
(import org.allbinary.game.tick.TickableInterface [TickableInterface])
(import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
; Java interface
(defclass [java_inherited_overloads] RTSPlayerLayerInterface [#* (java_bases GameNotificationHudCompositeInterface BuildMenuCompositeInterface PlayerGameInputCompositeInterface DestroyedEventListenerInterface TickableInterface PathFindingLayerInterface)]
  (defn getCapital [self]
    (import org.allbinary.game.layer.capital.Capital [Capital])
    (raise (NotImplementedError)))
  (defn getRTSFormInput [self]
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (raise (NotImplementedError)))
  (defn add [self #^ Sound sound]
    (import org.allbinary.media.audio.Sound [Sound])
    (raise (NotImplementedError)))
  (defn getPlayerOwnedRTSLayers [self]
    (raise (NotImplementedError)))
  (defn implmentsArtificialIntelligenceCompositeInterface [self]
    (raise (NotImplementedError))))

; from org.allbinary.game.input.form.RTSFormInput import RTSFormInput
; from org.allbinary.game.layer.capital.Capital import Capital
; from org.allbinary.media.audio.Sound import Sound

