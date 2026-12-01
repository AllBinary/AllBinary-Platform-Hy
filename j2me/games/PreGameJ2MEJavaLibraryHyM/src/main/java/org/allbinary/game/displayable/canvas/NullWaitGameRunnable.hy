; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.displayable.canvas.GameRunnable [GameRunnable])
(defclass [java_inherited_overloads] NullWaitGameRunnable [GameRunnable]
  (setv #^ GameRunnable instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return NullWaitGameRunnable.instance)))

(defn _NullWaitGameRunnable_instance []
  (return (NullWaitGameRunnable)))

(lazy_static NullWaitGameRunnable "instance" _NullWaitGameRunnable_instance)

