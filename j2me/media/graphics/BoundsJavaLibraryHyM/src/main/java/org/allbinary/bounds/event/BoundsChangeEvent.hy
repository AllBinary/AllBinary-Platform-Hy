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
; package org.allbinary.bounds.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] BoundsChangeEvent [AllBinaryEventObject]
  (defn __init__ [self rectangle]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (. (super) (__init__ rectangle))
    None)
  (defn getRectangle [self]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (return (self.getSource))))

; from org.allbinary.graphics.Rectangle import Rectangle

