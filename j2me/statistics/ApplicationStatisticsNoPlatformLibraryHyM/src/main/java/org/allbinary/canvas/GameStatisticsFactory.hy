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
; package org.allbinary.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.canvas.BaseGameStatistics [BaseGameStatistics])
;NoPlatform
(defclass [java_inherited_overloads] GameStatisticsFactory [BaseGameStatistics]
  (setv #^ GameStatisticsFactory instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return GameStatisticsFactory.instance))
  (defn add [self string]
    None)
  (defn toString [self]
    (raise (RuntimeError)))
  (defn __str__ [self]
    (return (self.toString))))

(defn _GameStatisticsFactory_instance []
  (return (GameStatisticsFactory)))

(lazy_static GameStatisticsFactory "instance" _GameStatisticsFactory_instance)

