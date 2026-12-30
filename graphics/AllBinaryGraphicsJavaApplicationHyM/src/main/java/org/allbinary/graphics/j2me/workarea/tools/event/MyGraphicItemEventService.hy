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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MyGraphicItemEventService []
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ EventListenerList listenerList None)
  (setv #^ str DELETE "delete")
  (setv #^ str DESELECT "deselect")
  (setv #^ str SELECT "select")
  (setv #^ str DUPLICATE "duplicate")
  (setv #^ str ROTATE "rotate")
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] addListener [#^ MyGraphicItemEventListener listener]
    (import java.util.EventListener [EventListener])
    (with [(java_monitor MyGraphicItemEventService.CLASS_LOCK_OBJECT)]
      (MyGraphicItemEventService.listenerList.add (type listener) listener))
    None)
  (defn [staticmethod] removeListener [#^ MyGraphicItemEventListener listener]
    (import java.util.EventListener [EventListener])
    (with [(java_monitor MyGraphicItemEventService.CLASS_LOCK_OBJECT)]
      (MyGraphicItemEventService.listenerList.remove (type listener) listener))
    None)
  (defn [staticmethod] fire [#^ MyGraphicItemEvent evt]
    (with [(java_monitor MyGraphicItemEventService.CLASS_LOCK_OBJECT)]
      (setv listeners (MyGraphicItemEventService.listenerList.getListenerList))
      (for [i (range 0 (len listeners) 2)]
        (when (= (get listeners i) (type (get listeners (+ i 1))))
          (cond
            (= (java_compare_to (evt.getCommand) MyGraphicItemEventService.SELECT) 0)
              (. (get listeners (+ i 1)) (highlight evt))
            (= (java_compare_to (evt.getCommand) MyGraphicItemEventService.DESELECT) 0)
              (. (get listeners (+ i 1)) (deselect evt))
            (= (java_compare_to (evt.getCommand) MyGraphicItemEventService.DELETE) 0)
              (. (get listeners (+ i 1)) (delete evt))
            (= (java_compare_to (evt.getCommand) MyGraphicItemEventService.DUPLICATE) 0)
              (. (get listeners (+ i 1)) (duplicate evt))
            (= (java_compare_to (evt.getCommand) MyGraphicItemEventService.ROTATE) 0)
              (. (get listeners (+ i 1)) (rotate evt))))))
    None))

; from java.util.EventListener import EventListener
; from javax.swing.event.EventListenerList import EventListenerList
; from org.allbinary.thread.SynchObject import SynchObject
(defn _MyGraphicItemEventService_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static MyGraphicItemEventService "CLASS_LOCK_OBJECT" _MyGraphicItemEventService_CLASS_LOCK_OBJECT)
(defn _MyGraphicItemEventService_listenerList []
  (return (EventListenerList)))

(lazy_static MyGraphicItemEventService "listenerList" _MyGraphicItemEventService_listenerList)

