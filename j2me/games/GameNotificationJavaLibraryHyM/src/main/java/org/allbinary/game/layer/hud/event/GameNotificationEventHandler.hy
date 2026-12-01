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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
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
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeAllListeners_unlocked") (__get__ self __class__)))))
    None)
  (defn _removeAllListeners_unlocked [self]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.logic.util.event.NullEventListener [NullEventListener])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv eventListenerInterface NullEventListener.NULL_EVENT_LISTENER)
    (setv list_ self.eventListenerInterfaceList)
    (when (> (list_.size) 0)
      (setv eventListenerInterface (get list_.objectArray 0)))
    (java_super_call (super) "removeAllListeners")
    (when (!= eventListenerInterface NullEventListener.NULL_EVENT_LISTENER)
      (self.addListenerInterface eventListenerInterface))
    None)
  (defn [staticmethod] getInstance []
    (return GameNotificationEventHandler.instance))
  (defn process [self eventObject eventListenerInterface]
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

