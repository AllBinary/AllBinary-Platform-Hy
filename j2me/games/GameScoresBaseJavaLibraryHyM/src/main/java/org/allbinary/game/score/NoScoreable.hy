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
; package org.allbinary.game.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.score.Scoreable [Scoreable])
(defclass [java_inherited_overloads] NoScoreable [Scoreable]
  (setv #^ NoScoreable SINGLETON None)
  (defn [staticmethod] getInstance []
    (return NoScoreable.SINGLETON))
  (defn __init__ [self]
    (. (super) (__init__ 0))
    None)
  (defn addPoints [self points]
    None)
  (defn removePoints [self points]
    None))

(defn _NoScoreable_SINGLETON []
  (return (NoScoreable)))

(lazy_static NoScoreable "SINGLETON" _NoScoreable_SINGLETON)

