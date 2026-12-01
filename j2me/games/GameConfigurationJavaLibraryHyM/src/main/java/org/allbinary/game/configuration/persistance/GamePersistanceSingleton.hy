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
; package org.allbinary.game.configuration.persistance
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.configuration.persistance.KeyValuePersistance [KeyValuePersistance])
(defclass [java_inherited_overloads] GamePersistanceSingleton [KeyValuePersistance]
  (setv #^ GamePersistanceSingleton GAME_PERSISTANCE None)
  (defn [staticmethod] getInstance []
    (return GamePersistanceSingleton.GAME_PERSISTANCE))
  (defn __init__ [self]
    (import org.allbinary.game.configuration.persistance.GamePersistanceStrings [GamePersistanceStrings])
    (. (super) (__init__ (. (GamePersistanceStrings.getInstance) SAVED_GAME_RECORD_ID)))
    None))

(defn _GamePersistanceSingleton_GAME_PERSISTANCE []
  (return (GamePersistanceSingleton)))

(lazy_static GamePersistanceSingleton "GAME_PERSISTANCE" _GamePersistanceSingleton_GAME_PERSISTANCE)

