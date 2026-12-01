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
; package org.allbinary.media.graphics.geography.map.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] GeographicMapCellPositionEventHandler [BasicEventHandler]
  (setv #^ GeographicMapCellPositionEventHandler instance None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "list_" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (return GeographicMapCellPositionEventHandler.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn addListener [self miniMapLayer]
    (import org.allbinary.game.layer.geographic.map.MiniMapLayer [MiniMapLayer])
    (when (not (self.list_.contains miniMapLayer))
      (self.list_.add miniMapLayer))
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
    (import org.allbinary.game.layer.geographic.map.MiniMapLayer [MiniMapLayer])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (setv index (self.list_.size))
    (while (>= (setx index (- index 1)) 0)
      (try
        (setv miniMapLayer (self.list_.get index))
        (miniMapLayer.onGeographicMapCellPositionEvent eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e))))
    (java_super_call (super) "fireEvent" eventObject)
    None)
  (defn fireRemoveEvent [self eventObject]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_fireRemoveEvent_unlocked") (__get__ self __class__)) eventObject)))
    None)
  (defn _fireRemoveEvent_unlocked [self eventObject]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.geographic.map.MiniMapLayer [MiniMapLayer])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (setv list_ self.eventListenerInterfaceList)
    (setv index (self.list_.size))
    (while (>= (setx index (- index 1)) 0)
      (try
        (setv miniMapLayer (self.list_.get index))
        (miniMapLayer.onRemoveGeographicMapCellPositionEvent eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e))))
    (setv eventListenerInterface None)
    (setv geographicMapCellPositionEventListenerInterface None)
    (setv size (list_.size))
    (for [index (range 0 size)]
      (try
        (setv eventListenerInterface (list_.get index))
        (setv geographicMapCellPositionEventListenerInterface eventListenerInterface)
        (geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e))))
    None)
  (defn process [self eventObject eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv geographicMapCellPositionEventListenerInterface eventListenerInterface)
    (geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent eventObject)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.game.layer.geographic.map.MiniMapLayer import MiniMapLayer
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.logic.util.event.EventStrings import EventStrings
(defn _GeographicMapCellPositionEventHandler_instance []
  (return (GeographicMapCellPositionEventHandler)))

(lazy_static GeographicMapCellPositionEventHandler "instance" _GeographicMapCellPositionEventHandler_instance)

