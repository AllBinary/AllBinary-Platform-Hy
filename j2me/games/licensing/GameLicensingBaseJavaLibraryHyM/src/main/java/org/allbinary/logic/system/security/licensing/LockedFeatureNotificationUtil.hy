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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LockedFeatureNotificationUtil []
  (setv #^ LockedFeatureNotificationUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (setv self.gameNotificationEvent (GameNotificationEvent self (. (LicenseStrings.getInstance) LOCKED) (. (SmallIntegerSingletonFactory.getInstance) (getAt 3)) (. (BasicColorFactory.getInstance) RED) (. (BooleanFactory.getInstance) FALSE)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return LockedFeatureNotificationUtil.instance))
  (defn fire [self]
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (import org.allbinary.media.audio.PrimaryPlayerQueueFactory [PrimaryPlayerQueueFactory])
    (. (PrimaryPlayerQueueFactory.getInstance) (add (ErrorSound.getInstance)))
    (. (GameNotificationEventHandler.getInstance) (fireEvent self.gameNotificationEvent))
    None)
  (defn fireWithColor [self #^ BasicColor basicColor]
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (import org.allbinary.media.audio.PrimaryPlayerQueueFactory [PrimaryPlayerQueueFactory])
    (. (PrimaryPlayerQueueFactory.getInstance) (add (ErrorSound.getInstance)))
    (self.gameNotificationEvent.setBasicColorP basicColor)
    (. (GameNotificationEventHandler.getInstance) (fireEvent self.gameNotificationEvent))
    None))

; from org.allbinary.game.layer.hud.event.GameNotificationEvent import GameNotificationEvent
; from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.media.audio.ErrorSound import ErrorSound
; from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
(import org.allbinary.logic.system.security.licensing.LicenseStrings [LicenseStrings])
(defn _LockedFeatureNotificationUtil_instance []
  (return (LockedFeatureNotificationUtil)))

(lazy_static LockedFeatureNotificationUtil "instance" _LockedFeatureNotificationUtil_instance)

