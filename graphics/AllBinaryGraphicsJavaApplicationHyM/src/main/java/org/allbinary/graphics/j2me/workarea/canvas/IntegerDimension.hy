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
; package org.allbinary.graphics.j2me.workarea.canvas
(import __future__ [annotations])
(defclass IntegerDimension []
  (defn _init_fields [self]
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    None)
  (defn __init__ [self width height]
    (__class__._init_fields self)
    (self.setWidth width)
    (self.setHeight height)
    None)
  (defn getWidth [self]
    (return self.width))
  (defn setWidth [self width]
    (setv self.width width)
    None)
  (defn getHeight [self]
    (return self.height))
  (defn setHeight [self height]
    (setv self.height height)
    None))


