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
; package org.allbinary.view
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.GPoint [GPoint])
(defclass [java_inherited_overloads] ViewPositionBase [GPoint]
  (setv #^ ViewPositionBase NULL_VIEW_POSITION None)
  (defn __init__ [self x y z]
    (. (super) (__init__ x y z))
    None)
  (defn getX2 [self]
    (return (self.getX)))
  (defn getY2 [self]
    (return (self.getY)))
  (defn getZ2 [self]
    (return (self.getZ)))
  (defn setAllbinaryLayer [self allbinaryLayer]
    None))

(defn _ViewPositionBase_NULL_VIEW_POSITION []
  (return (ViewPositionBase 0 0 0)))

(lazy_static ViewPositionBase "NULL_VIEW_POSITION" _ViewPositionBase_NULL_VIEW_POSITION)

