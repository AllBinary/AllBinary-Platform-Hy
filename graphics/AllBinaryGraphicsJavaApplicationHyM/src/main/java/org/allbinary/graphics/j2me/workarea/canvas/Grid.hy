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
(defclass Grid []
  (defn _init_fields [self]
    (when (not-in "grid" (vars self))
      (setv self.grid None))
    (setv self.isGridOn True)
    (setv self.isGridPossible False)
    (setv self.zoom 3)
    (setv self.isChanged True)
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    None)
  (defn _constructor1 [self grid]
    (__class__._init_fields self)
    (setv self.grid grid.grid)
    (self.showGrid grid.isGridOn)
    (setv self.isGridPossible grid.isGridPossible)
    (self.setZoom (grid.getZoom))
    None)
  (defn isGridOn [self]
    (return self.isGridOn))
  (defn isGridPossible [self]
    (return self.isGridPossible))
  (defn getGrid [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (return self.grid))
  (defn getZoom [self]
    (return self.zoom))
  (defn showGrid [self value]
    (setv self.isGridOn value)
    None)
  (defn setZoom [self zoom]
    (setv self.zoom zoom)
    (when (< self.zoom 1)
      (setv zoom 1))
    (setv self.isChanged True)
    None))

; from org.allbinary.graphics.GPoint import GPoint

