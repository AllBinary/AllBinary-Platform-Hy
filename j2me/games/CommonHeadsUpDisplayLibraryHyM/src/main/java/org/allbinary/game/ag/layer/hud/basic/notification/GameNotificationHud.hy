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
; package org.allbinary.game.ag.layer.hud.basic.notification
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.graphics.hud.BasicHud [BasicHud])
(import org.allbinary.game.layer.hud.event.GameNotificationListenerInterface [GameNotificationListenerInterface])
(defclass [java_inherited_overloads] GameNotificationHud [#* (java_bases BasicHud GameNotificationListenerInterface)]
  (setv #^ GameNotificationHud NULL_GAME_NOTIFICATION None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "METHOD_NAME" None))
    (. (vars self) (setdefault "lastGameNotificationEvent" None))
    None)
  (defn _init_fields [self]
    (setv self.METHOD_NAME "onGameNotificationEvent")
    (setv self.lastGameNotificationEvent GameNotification.NULL_GAME_NOTIFICATION_EVENT)
    None)
  (defn __init__ [self #^ int location #^ int direction #^ int bufferZone #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ location direction bufferZone basicColor))
    (__class__._init_fields self)
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onGameNotificationEvent [self #^ GameNotificationEvent gameNotificationEvent]
    (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
    (when (is-not self.lastGameNotificationEvent gameNotificationEvent)
      (setv self.lastGameNotificationEvent gameNotificationEvent)
      (self.logUtil.putF (gameNotificationEvent.getString) self self.METHOD_NAME))
    (self.add (gameNotificationEvent.getString) (gameNotificationEvent.getSeconds) (gameNotificationEvent.getBasicColorP) (gameNotificationEvent.getPermanent))
    None)
  (defn add [self #^ str string #^ int seconds #^ BasicColor basicColor #^ bool permanent]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn processTick [self]
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn clear [self]
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.graphics.hud.BasicHudFactory import BasicHudFactory
; from org.allbinary.game.layer.hud.event.GameNotificationEvent import GameNotificationEvent
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
(import org.allbinary.game.ag.layer.hud.basic.notification.GameNotification [GameNotification])
(defn _GameNotificationHud_NULL_GAME_NOTIFICATION []
  (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
  (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
  (return (GameNotificationHud (. (BasicHudFactory.getInstance) TOPCENTER) (. (BasicHudFactory.getInstance) HORIZONTAL) 0 (. (BasicColorFactory.getInstance) RED))))

(lazy_static GameNotificationHud "NULL_GAME_NOTIFICATION" _GameNotificationHud_NULL_GAME_NOTIFICATION)

