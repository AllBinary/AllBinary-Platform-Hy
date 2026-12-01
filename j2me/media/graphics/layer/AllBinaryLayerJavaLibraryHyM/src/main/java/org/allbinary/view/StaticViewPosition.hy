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
(import org.allbinary.view.ViewPosition [ViewPosition])
(defclass [java_inherited_overloads] StaticViewPosition [ViewPosition]
  (defn __init__ [self x y z]
    (. (super) (__init__ x y z))
    None)
  (defn getX [self]
    (return (self.getRawX)))
  (defn getY [self]
    (return (self.getRawY)))
  (defn getZ [self]
    (return (self.getRawZ))))


