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
; package org.allbinary.game.input.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.event.UpGameKeyEventHandlerBase [UpGameKeyEventHandlerBase])
(defclass [java_inherited_overloads] UpGameKeyEventHandler [UpGameKeyEventHandlerBase]
  (setv #^ UpGameKeyEventHandler instance None)
  (setv #^ (get list UpGameKeyEventHandlerBase) instanceArray None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "playerInputIdFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.LocalPlayerInputIdFactory [LocalPlayerInputIdFactory])
    (setv self.playerInputIdFactory (LocalPlayerInputIdFactory.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return UpGameKeyEventHandler.instance))
  (defn getInstanceForDevice [self deviceId]
    (setv playerInputId (self.playerInputIdFactory.getPlayerForDevice deviceId))
    (return (get UpGameKeyEventHandler.instanceArray playerInputId)))
  (defn getInstanceForPlayer [self playerInputId]
    (return (get UpGameKeyEventHandler.instanceArray playerInputId)))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn removeAllListeners [self]
    (java_super_call (super) "removeAllListeners")
    (for [index (range (- (len UpGameKeyEventHandler.instanceArray) 1) (- 0 1) (- 1))]
      (. (get UpGameKeyEventHandler.instanceArray index) (removeAllListeners)))
    None)
  (defn removeListenerSingleThreaded [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (java_super_call (super) "removeListenerSingleThreaded" eventListenerInterface)
    (for [index (range (- (len UpGameKeyEventHandler.instanceArray) 1) (- 0 1) (- 1))]
      (. (get UpGameKeyEventHandler.instanceArray index) (removeListenerSingleThreaded eventListenerInterface)))
    None)
  (defn removeListener [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (java_super_call (super) "removeListener" eventListenerInterface)
    (for [index (range (- (len UpGameKeyEventHandler.instanceArray) 1) (- 0 1) (- 1))]
      (. (get UpGameKeyEventHandler.instanceArray index) (removeListener eventListenerInterface)))
    None))

; from org.allbinary.game.input.LocalPlayerInputIdFactory import LocalPlayerInputIdFactory
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
(defn _UpGameKeyEventHandler_instance []
  (return (UpGameKeyEventHandler)))

(lazy_static UpGameKeyEventHandler "instance" _UpGameKeyEventHandler_instance)
(defn _UpGameKeyEventHandler_instanceArray []
  (import org.allbinary.game.input.event.UpGameKeyEventHandlerBase [UpGameKeyEventHandlerBase])
  (import org.allbinary.game.input.event.UpGameKeyEventHandlerBase [UpGameKeyEventHandlerBase])
  (import org.allbinary.game.input.event.UpGameKeyEventHandlerBase [UpGameKeyEventHandlerBase])
  (import org.allbinary.game.input.event.UpGameKeyEventHandlerBase [UpGameKeyEventHandlerBase])
  (import org.allbinary.game.input.event.UpGameKeyEventHandlerBase [UpGameKeyEventHandlerBase])
  (import org.allbinary.game.input.event.UpGameKeyEventHandlerBase [UpGameKeyEventHandlerBase])
  (return [(UpGameKeyEventHandlerBase) (UpGameKeyEventHandlerBase) (UpGameKeyEventHandlerBase) (UpGameKeyEventHandlerBase) (UpGameKeyEventHandlerBase) (UpGameKeyEventHandlerBase)]))

(lazy_static UpGameKeyEventHandler "instanceArray" _UpGameKeyEventHandler_instanceArray)

