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
; package org.allbinary.layer.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] LayerManagerEventHandler [BasicEventHandler]
  (setv #^ LayerManagerEventHandler instance None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "list_" None))
    (. (vars self) (setdefault "CREATE" None))
    (. (vars self) (setdefault "DELETE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    (setv self.CREATE "Create")
    (setv self.DELETE "Delete")
    None)
  (defn [staticmethod] getInstance []
    (return LayerManagerEventHandler.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn addListener [self layerManagerEventListener]
    (when (not (self.list_.contains layerManagerEventListener))
      (self.list_.add layerManagerEventListener))
    None)
  (defn removeAllListeners [self]
    (self.list_.clear)
    (java_super_call (super) "removeAllListeners")
    None)
  (defn removeListener [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.list_.remove eventListenerInterface)
    (java_super_call (super) "removeListener" eventListenerInterface)
    None)
  (defn fireEvent [self eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (setv index (self.list_.size))
    (while (>= (setx index (- index 1)) 0)
      (try
        (setv layerManagerEventListener (get self.list_.objectArray index))
        (layerManagerEventListener.onCreateLayerManagerEvent eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e))))
    (java_super_call (super) "fireEvent" eventObject)
    None)
  (defn fireDeleteEvent [self eventObject]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_fireDeleteEvent_unlocked") (__get__ self __class__)) eventObject)))
    None)
  (defn _fireDeleteEvent_unlocked [self eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv index (self.list_.size))
    (while (>= (setx index (- index 1)) 0)
      (try
        (setv layerManagerEventListener (get self.list_.objectArray index))
        (layerManagerEventListener.onDeleteLayerManagerEvent eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e))))
    (setv eventListenerInterfaceList self.eventListenerInterfaceList)
    (setv eventListenerInterface None)
    (setv layerManagerEventListenerInterface None)
    (setv listenerIndex 0)
    (while (< listenerIndex (eventListenerInterfaceList.size))
      (try
        (setv eventListenerInterface (get eventListenerInterfaceList.objectArray listenerIndex))
        (setv layerManagerEventListenerInterface eventListenerInterface)
        (layerManagerEventListenerInterface.onDeleteLayerManagerEvent eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e)))
      (+= listenerIndex 1))
    None)
  (defn process [self eventObject eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv layerManagerEventListenerInterface eventListenerInterface)
    (layerManagerEventListenerInterface.onCreateLayerManagerEvent eventObject)
    None))

; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _LayerManagerEventHandler_instance []
  (return (LayerManagerEventHandler)))

(lazy_static LayerManagerEventHandler "instance" _LayerManagerEventHandler_instance)

