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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TextNotificationUtil []
  (setv #^ TextNotificationUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (setv self.TWO (. (SmallIntegerSingletonFactory.getInstance) (getAt 2)))
    (setv self.FALSE (. (BooleanFactory.getInstance) FALSE))
    (setv self.gameNotificationEventHandler (GameNotificationEventHandler.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return TextNotificationUtil.instance))
  (defn fireError [self #^ str message]
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (import org.allbinary.media.audio.PrimaryPlayerQueueFactory [PrimaryPlayerQueueFactory])
    (. (PrimaryPlayerQueueFactory.getInstance) (add (ErrorSound.getInstance)))
    (self.fire message)
    None)
  (defn fireNew [self #^ str message]
    (import org.allbinary.media.audio.PrimaryPlayerQueueFactory [PrimaryPlayerQueueFactory])
    (import org.allbinary.media.audio.SelectSound [SelectSound])
    (. (PrimaryPlayerQueueFactory.getInstance) (add (SelectSound.getInstance)))
    (self.fire message)
    None)
  (defn fireSuccess [self #^ str message]
    (import org.allbinary.media.audio.PrimaryPlayerQueueFactory [PrimaryPlayerQueueFactory])
    (import org.allbinary.media.audio.SelectSound [SelectSound])
    (. (PrimaryPlayerQueueFactory.getInstance) (add (SelectSound.getInstance)))
    (self.fire message)
    None)
  (defn fire [self #^ str message]
    (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (setv gameNotificationEvent (GameNotificationEvent self message self.TWO (. (BasicColorFactory.getInstance) RED) self.FALSE))
    (self.gameNotificationEventHandler.fireEvent gameNotificationEvent)
    None))

; from org.allbinary.game.layer.hud.event.GameNotificationEvent import GameNotificationEvent
; from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.media.audio.ErrorSound import ErrorSound
; from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
; from org.allbinary.media.audio.SelectSound import SelectSound
(defn _TextNotificationUtil_instance []
  (return (TextNotificationUtil)))

(lazy_static TextNotificationUtil "instance" _TextNotificationUtil_instance)

