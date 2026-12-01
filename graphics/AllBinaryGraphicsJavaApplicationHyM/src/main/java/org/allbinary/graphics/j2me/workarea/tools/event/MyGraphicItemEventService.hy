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
; package org.allbinary.graphics.j2me.workarea.tools.event
(import __future__ [annotations])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MyGraphicItemEventService []
  (setv #^ EventListenerList listenerList None)
  (setv #^ str DELETE "delete")
  (setv #^ str DESELECT "deselect")
  (setv #^ str SELECT "select")
  (setv #^ str DUPLICATE "duplicate")
  (setv #^ str ROTATE "rotate")
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] addListener [listener]
    (with [MyGraphicItemEventService._lock]
      (return (MyGraphicItemEventService._addListener_unlocked listener)))
    None)
  (defn [staticmethod] _addListener_unlocked [listener]
    (import java.util.EventListener [EventListener])
    (MyGraphicItemEventService.listenerList.add (type listener) listener)
    None)
  (defn [staticmethod] removeListener [listener]
    (with [MyGraphicItemEventService._lock]
      (return (MyGraphicItemEventService._removeListener_unlocked listener)))
    None)
  (defn [staticmethod] _removeListener_unlocked [listener]
    (import java.util.EventListener [EventListener])
    (MyGraphicItemEventService.listenerList.remove (type listener) listener)
    None)
  (defn [staticmethod] fire [evt]
    (with [MyGraphicItemEventService._lock]
      (return (MyGraphicItemEventService._fire_unlocked evt)))
    None)
  (defn [staticmethod] _fire_unlocked [evt]
    (setv listeners (MyGraphicItemEventService.listenerList.getListenerList))
    (for [i (range 0 (len listeners) 2)]
      (when (= (get listeners i) (type (get listeners (+ i 1))))
        (cond
          (= (. (evt.getCommand) (compareTo MyGraphicItemEventService.SELECT)) 0)
            (. (get listeners (+ i 1)) (highlight evt))
          (= (. (evt.getCommand) (compareTo MyGraphicItemEventService.DESELECT)) 0)
            (. (get listeners (+ i 1)) (deselect evt))
          (= (. (evt.getCommand) (compareTo MyGraphicItemEventService.DELETE)) 0)
            (. (get listeners (+ i 1)) (delete evt))
          (= (. (evt.getCommand) (compareTo MyGraphicItemEventService.DUPLICATE)) 0)
            (. (get listeners (+ i 1)) (duplicate evt))
          (= (. (evt.getCommand) (compareTo MyGraphicItemEventService.ROTATE)) 0)
            (. (get listeners (+ i 1)) (rotate evt)))))
    None))

; from java.util.EventListener import EventListener
; from javax.swing.event.EventListenerList import EventListenerList
(defn _MyGraphicItemEventService_listenerList []
  (return (EventListenerList)))

(lazy_static MyGraphicItemEventService "listenerList" _MyGraphicItemEventService_listenerList)

