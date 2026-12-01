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
; package org.allbinary.graphics.j2me.workarea.canvas.event
(import __future__ [annotations])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MyCanvasEventService []
  (setv #^ EventListenerList listenerList None)
  (setv #^ str DELETE "delete")
  (setv #^ str DUPLICATE "duplicate")
  (setv #^ str SELECT "select")
  (setv #^ str ROTATE "rotate")
  (setv #^ str EXPLODE "explode")
  (setv #^ str AUTOEXPLODE "autoExplode")
  (setv #^ str CENTER "center")
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] addListener [listener]
    (with [MyCanvasEventService._lock]
      (return (MyCanvasEventService._addListener_unlocked listener)))
    None)
  (defn [staticmethod] _addListener_unlocked [listener]
    (import java.util.EventListener [EventListener])
    (MyCanvasEventService.listenerList.add (type listener) listener)
    None)
  (defn [staticmethod] removeListener [listener]
    (with [MyCanvasEventService._lock]
      (return (MyCanvasEventService._removeListener_unlocked listener)))
    None)
  (defn [staticmethod] _removeListener_unlocked [listener]
    (import java.util.EventListener [EventListener])
    (MyCanvasEventService.listenerList.remove (type listener) listener)
    None)
  (defn [staticmethod] fire [evt]
    (with [MyCanvasEventService._lock]
      (return (MyCanvasEventService._fire_unlocked evt)))
    None)
  (defn [staticmethod] _fire_unlocked [evt]
    (setv listeners (MyCanvasEventService.listenerList.getListenerList))
    (for [i (range 0 (len listeners) 2)]
      (when (= (get listeners i) (type (get listeners (+ i 1))))
        (cond
          (= (. (evt.getCommand) (compareTo MyCanvasEventService.DELETE)) 0)
            (. (get listeners (+ i 1)) (delete evt))
          (= (. (evt.getCommand) (compareTo MyCanvasEventService.DUPLICATE)) 0)
            (. (get listeners (+ i 1)) (duplicate evt))
          (= (. (evt.getCommand) (compareTo MyCanvasEventService.SELECT)) 0)
            (. (get listeners (+ i 1)) (select evt))
          (= (. (evt.getCommand) (compareTo MyCanvasEventService.ROTATE)) 0)
            (. (get listeners (+ i 1)) (rotate evt))
          (= (. (evt.getCommand) (compareTo MyCanvasEventService.EXPLODE)) 0)
            (. (get listeners (+ i 1)) (explode evt))
          (= (. (evt.getCommand) (compareTo MyCanvasEventService.AUTOEXPLODE)) 0)
            (. (get listeners (+ i 1)) (autoExplode evt))
          (= (. (evt.getCommand) (compareTo MyCanvasEventService.CENTER)) 0)
            (. (get listeners (+ i 1)) (center evt)))))
    None))

; from java.util.EventListener import EventListener
; from javax.swing.event.EventListenerList import EventListenerList
(defn _MyCanvasEventService_listenerList []
  (return (EventListenerList)))

(lazy_static MyCanvasEventService "listenerList" _MyCanvasEventService_listenerList)

