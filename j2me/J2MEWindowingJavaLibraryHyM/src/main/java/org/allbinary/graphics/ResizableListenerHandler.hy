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
; package org.allbinary.graphics
(import __future__ [annotations])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ResizableListenerHandler []
  (setv #^ ResizableListenerHandler instance None)
  (setv _lock (threading.RLock))
  (defn [staticmethod] getInstance []
    (return ResizableListenerHandler.instance))
  (defn setListener [self resizableListenerInterface]
    None)
  (defn fire [self isFullScreen]
    None)
  (defn fireEvent [self value]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_fireEvent_unlocked") (__get__ self __class__)) value)))
    None)
  (defn _fireEvent_unlocked [self value]
    None))

(defn _ResizableListenerHandler_instance []
  (return (ResizableListenerHandler)))

(lazy_static ResizableListenerHandler "instance" _ResizableListenerHandler_instance)

