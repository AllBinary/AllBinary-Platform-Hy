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
; package org.allbinary.input.media.image.capture
(import __future__ [annotations])
(import threading)
(defclass ProcessingFrameIndexFactory []
  (setv #^ int currentFrame 0)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] next []
    (with [ProcessingFrameIndexFactory._lock]
      (return (ProcessingFrameIndexFactory._next_unlocked)))
    None)
  (defn [staticmethod] _next_unlocked []
    (return (- (or (setattr ProcessingFrameIndexFactory "currentFrame" (+ ProcessingFrameIndexFactory.currentFrame 1)) ProcessingFrameIndexFactory.currentFrame) 1))))


