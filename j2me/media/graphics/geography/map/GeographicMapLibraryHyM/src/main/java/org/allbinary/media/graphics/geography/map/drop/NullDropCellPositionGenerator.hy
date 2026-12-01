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
; package org.allbinary.media.graphics.geography.map.drop
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator [BaseDropCellPositionGenerator])
(defclass [java_inherited_overloads] NullDropCellPositionGenerator [BaseDropCellPositionGenerator]
  (setv #^ NullDropCellPositionGenerator instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return NullDropCellPositionGenerator.instance)))

(defn _NullDropCellPositionGenerator_instance []
  (return (NullDropCellPositionGenerator)))

(lazy_static NullDropCellPositionGenerator "instance" _NullDropCellPositionGenerator_instance)

