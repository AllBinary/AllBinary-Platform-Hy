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
(defclass GameNotification []
  (setv #^ GameNotificationEvent NULL_GAME_NOTIFICATION_EVENT None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.stringList (BasicArrayListD))
    (setv self.timeList (BasicArrayListD))
    (setv self.colorList (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn add [self #^ str string #^ int seconds #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (when (not (self.stringList.contains string))
      (self.stringList.add string)
      (self.timeList.add seconds)
      (self.colorList.add basicColor))
    None)
  (defn clear [self]
    (self.stringList.clear)
    (self.timeList.clear)
    (self.colorList.clear)
    None)
  (defn getSize [self]
    (return (self.stringList.size))))

; from org.allbinary.game.layer.hud.event.GameNotificationEvent import GameNotificationEvent
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _GameNotification_NULL_GAME_NOTIFICATION_EVENT []
  (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
  (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
  (import org.allbinary.logic.NullUtil [NullUtil])
  (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (GameNotificationEvent (. (NullUtil.getInstance) NULL_OBJECT) (. (StringUtil.getInstance) EMPTY_STRING) (int 0) (. (BasicColorFactory.getInstance) RED) (. (BooleanFactory.getInstance) FALSE))))

(lazy_static GameNotification "NULL_GAME_NOTIFICATION_EVENT" _GameNotification_NULL_GAME_NOTIFICATION_EVENT)

