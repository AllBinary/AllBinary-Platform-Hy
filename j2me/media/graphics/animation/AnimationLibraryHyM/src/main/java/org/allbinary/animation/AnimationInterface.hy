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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.paint.LocationPaintableInterface [LocationPaintableInterface])
; Java interface
(defclass [java_inherited_overloads] AnimationInterface [LocationPaintableInterface]
  (defn nextFrame [self]
    (raise (NotImplementedError)))
  (defn paintThreedXYZ [self graphics x y z]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (NotImplementedError))))

; from javax.microedition.lcdui.Graphics import Graphics

