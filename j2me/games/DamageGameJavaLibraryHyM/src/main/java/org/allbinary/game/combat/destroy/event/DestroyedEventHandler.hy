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
; package org.allbinary.game.combat.destroy.event
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] DestroyedEventHandler [BasicEventHandler]
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ DestroyedEventHandler instance None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "list_" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (with [(java_monitor DestroyedEventHandler.CLASS_LOCK_OBJECT)]
      (return DestroyedEventHandler.instance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn addListener [self #^ CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (when (not (self.list_.contains collidableDestroyableDamageableLayer))
      (self.list_.add collidableDestroyableDamageableLayer))
    None)
  (defn removeAllListeners [self]
    (with [(java_monitor self.lockObject)]
      (self.list_.clear)
      (java_super_call (super) "removeAllListeners"))
    None)
  (defn removeListener [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (with [(java_monitor self.lockObject)]
      (self.list_.remove eventListenerInterface)
      (java_super_call (super) "removeListener" eventListenerInterface))
    None)
  (defn fireEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (setv index (self.list_.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (try
        (setv collidableDestroyableDamageableLayer (get self.list_.objectArray index))
        (collidableDestroyableDamageableLayer.onDestroyed eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e))))
    (java_super_call (super) "fireEvent" eventObject)
    None)
  (defn process [self #^ AllBinaryEventObject eventObject #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv destroyedEventListenerInterface eventListenerInterface)
    (destroyedEventListenerInterface.onDestroyed eventObject)
    None))

; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _DestroyedEventHandler_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static DestroyedEventHandler "CLASS_LOCK_OBJECT" _DestroyedEventHandler_CLASS_LOCK_OBJECT)
(defn _DestroyedEventHandler_instance []
  (return (DestroyedEventHandler)))

(lazy_static DestroyedEventHandler "instance" _DestroyedEventHandler_instance)

