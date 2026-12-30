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
; package org.allbinary.game.layer.hud.event
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] GameNotificationEventHandler [BasicEventHandler]
  (setv #^ GameNotificationEventHandler instance None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "enabled" False))
    None)
  (defn _init_fields [self]
    (setv self.enabled True)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn removeAllListeners [self]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.logic.util.event.NullEventListener [NullEventListener])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor self.lockObject)]
      (setv eventListenerInterface NullEventListener.NULL_EVENT_LISTENER)
      (setv list_ self.eventListenerInterfaceList)
      (when (> (list_.size) 0)
        (setv eventListenerInterface (get list_.objectArray 0)))
      (java_super_call (super) "removeAllListeners")
      (when (is-not eventListenerInterface NullEventListener.NULL_EVENT_LISTENER)
        (self.addListenerInterface eventListenerInterface)))
    None)
  (defn [staticmethod] getInstance []
    (return GameNotificationEventHandler.instance))
  (defn process [self #^ AllBinaryEventObject eventObject #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (when (not self.enabled)
      (return))
    (setv gameNotificationListenerInterface eventListenerInterface)
    (gameNotificationListenerInterface.onGameNotificationEvent eventObject)
    None))

; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.logic.util.event.NullEventListener import NullEventListener
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _GameNotificationEventHandler_instance []
  (return (GameNotificationEventHandler)))

(lazy_static GameNotificationEventHandler "instance" _GameNotificationEventHandler_instance)

