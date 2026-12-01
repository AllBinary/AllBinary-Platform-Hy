;
; AllBinary Open License Version 1
; Copyright (c) 2009 AllBinary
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
; package org.allbinary.android.input.motion.api1
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.input.motion.GameInputMotionInfo [GameInputMotionInfo])
(defclass [java_inherited_overloads] GameInputMotionInfoAPI1 [GameInputMotionInfo]
  (setv #^ GameInputMotionInfoAPI1 instance None)
  (defn [staticmethod] getInstance []
    (return GameInputMotionInfoAPI1.instance))
  (defn __init__ [self]
    (. (super) (__init__ 4 1))
    None))

(defn _GameInputMotionInfoAPI1_instance []
  (return (GameInputMotionInfoAPI1)))

(lazy_static GameInputMotionInfoAPI1 "instance" _GameInputMotionInfoAPI1_instance)

