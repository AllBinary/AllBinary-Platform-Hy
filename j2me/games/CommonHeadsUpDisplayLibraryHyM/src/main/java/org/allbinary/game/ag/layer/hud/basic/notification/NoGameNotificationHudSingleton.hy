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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NoGameNotificationHudSingleton []
  (setv #^ NoGameNotificationHudSingleton instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.gameNotificationHud GameNotificationHud.NULL_GAME_NOTIFICATION)
    None)
  (defn [staticmethod] getInstance []
    (return NoGameNotificationHudSingleton.instance))
  (defn __init__ [self]
    (import org.allbinary.game.ag.layer.hud.basic.notification.NoGameGameNotificationHud [NoGameGameNotificationHud])
    (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (try
      (setv basicHudFactory (BasicHudFactory.getInstance))
      (setv self.gameNotificationHud (NoGameGameNotificationHud))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    None)
  (defn getGameNotificationHud [self]
    (return self.gameNotificationHud)))

; from org.allbinary.game.graphics.hud.BasicHudFactory import BasicHudFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud [GameNotificationHud])
(defn _NoGameNotificationHudSingleton_instance []
  (return (NoGameNotificationHudSingleton)))

(lazy_static NoGameNotificationHudSingleton "instance" _NoGameNotificationHudSingleton_instance)

