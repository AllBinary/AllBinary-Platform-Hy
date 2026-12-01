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
; package org.allbinary.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import org.allbinary.layer.LayerManager [LayerManager])
(defclass [java_inherited_overloads] AllBinaryLayerManager [LayerManager]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "layerManagerEventHandler" None))
    (. (vars self) (setdefault "createLayerManagerEvent" None))
    (. (vars self) (setdefault "deleteLayerManagerEvent" None))
    (. (vars self) (setdefault "basicLayerProcessorArray" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.layer.event.LayerManagerEvent [LayerManagerEvent])
    (import org.allbinary.layer.event.LayerManagerEventHandler [LayerManagerEventHandler])
    (setv self.layerManagerEventHandler (LayerManagerEventHandler.getInstance))
    (setv self.createLayerManagerEvent (LayerManagerEvent self self.layerManagerEventHandler.CREATE))
    (setv self.deleteLayerManagerEvent (LayerManagerEvent self self.layerManagerEventHandler.DELETE))
    (setv self.basicLayerProcessorArray (* [None] 0))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.layer.LayerManagerNoDebug [LayerManagerNoDebug])
    (. (super) (__init__ (LayerManagerNoDebug.getInstance)))
    (__class__._init_fields self)
    None)
  (defn getLayerProcessorArray [self]
    (return self.basicLayerProcessorArray))
  (defn setLayerProcessorArray [self layerProcessorArray]
    (setv self.basicLayerProcessorArray layerProcessorArray)
    None)
  (defn log [self]
    (setv size (len self.basicLayerProcessorArray))
    (for [index (range 0 size)]
      (setv layerProcessorInterface (get self.basicLayerProcessorArray index)))
    None)
  (defn append [self layerInterface]
    (when (not (self.contains layerInterface))
      (self.appendProcessors layerInterface)
      (java_super_call (super) "append" layerInterface))
    None)
  (defn appendAt [self layerInterface index]
    (when (not (self.contains layerInterface))
      (self.appendProcessors layerInterface)
      (java_super_call (super) "appendAt" layerInterface index))
    None)
  (defn appendProcessors [self layerInterface]
    (self.createLayerManagerEvent.setLayerInterface layerInterface)
    (self.layerManagerEventHandler.fireEvent self.createLayerManagerEvent)
    (setv layerProcessorInterface None)
    (setv index (len self.basicLayerProcessorArray))
    (while (>= (setx index (- index 1)) 0)
      (setv layerProcessorInterface (get self.basicLayerProcessorArray index))
      (when (layerProcessorInterface.isProcessorLayer layerInterface)
        (. (layerProcessorInterface.getLayerManager) (append layerInterface))))
    None)
  (defn remove [self layerInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_remove_unlocked") (__get__ self __class__)) layerInterface)))
    None)
  (defn _remove_unlocked [self layerInterface]
    (self.deleteLayerManagerEvent.setLayerInterface layerInterface)
    (self.layerManagerEventHandler.fireDeleteEvent self.deleteLayerManagerEvent)
    (setv layerProcessorInterface None)
    (setv index (len self.basicLayerProcessorArray))
    (while (>= (setx index (- index 1)) 0)
      (setv layerProcessorInterface (get self.basicLayerProcessorArray index))
      (. (layerProcessorInterface.getLayerManager) (remove layerInterface)))
    (java_super_call (super) "remove" layerInterface)
    None)
  (defn process [self]
    (setv layerProcessorInterface None)
    (setv size (len self.basicLayerProcessorArray))
    (for [index (range 0 size)]
      (setv layerProcessorInterface (get self.basicLayerProcessorArray index))
      (layerProcessorInterface.process self))
    None)
  (defn cleanup [self]
    (setv layerProcessorInterface None)
    (setv size (len self.basicLayerProcessorArray))
    (for [index (range 0 size)]
      (setv layerProcessorInterface (get self.basicLayerProcessorArray index))
      (. (layerProcessorInterface.getLayerManager) (cleanup)))
    (java_super_call (super) "cleanup")
    None))

; from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
; from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler

