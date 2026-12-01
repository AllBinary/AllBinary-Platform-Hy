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
; package org.allbinary.input.motion
(import __future__ [annotations])
(defclass AllMotionRecognizer []
  (setv #^ int index 0)
  (defn _init_fields [self]
    (when (not-in "id" (vars self))
      (setv self.id 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (setv self.id (- (or (setattr AllMotionRecognizer "index" (+ AllMotionRecognizer.index 1)) AllMotionRecognizer.index) 1))
    None)
  (defn processStartMotionEvent [self x y deviceId modifiers]
    None)
  (defn processEndMotionEvent [self x y deviceId modifiers]
    None)
  (defn processDraggedMotionEvent [self x y deviceId modifiers]
    None)
  (defn processMovedMotionEvent [self x y deviceId modifiers]
    None)
  (defn processScrolledMotionEvent [self x y deviceId modifiers]
    None)
  (defn getId [self]
    (return self.id)))


