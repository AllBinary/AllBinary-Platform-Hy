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
; package org.allbinary.game.multiplayer.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
(import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayerInterface [MultiPlayerGameLayerInterface])
(defclass [java_inherited_overloads] MultiPlayerGameLayer [#* (java_bases CollidableDestroyableDamageableLayer MultiPlayerGameLayerInterface)]
  (defn __init__ [self #^ RemoteInfo remoteInfo #^ (get list Group) groupInterface #^ str name #^ Rectangle layerInfo #^ ViewPositionBase viewPosition]
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ groupInterface name layerInfo viewPosition))
    None)
  (defn getMultiplayerBehavior [self]
    (import org.allbinary.game.multiplayer.layer.MultiplayerBehavior [MultiplayerBehavior])
    (return MultiplayerBehavior.NULL_MULTIPLAYER_BEHAVIOR))
  (defn setPingInfo [self #^ bool show]
    None)
  (defn setFiring [self #^ int firing]
    None)
  (defn getFiring [self]
    (return 0)))

; from org.allbinary.game.identification.Group import Group
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.view.ViewPositionBase import ViewPositionBase

