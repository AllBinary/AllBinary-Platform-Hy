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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.configuration.persistance.KeyValuePersistance [KeyValuePersistance])
(defclass [java_inherited_overloads] GameConfigurationPersistanceSingleton [KeyValuePersistance]
  (setv #^ GameConfigurationPersistanceSingleton GAME_PERSISTANCE None)
  (defn [staticmethod] getInstance []
    (return GameConfigurationPersistanceSingleton.GAME_PERSISTANCE))
  (defn __init__ [self]
    (import org.allbinary.game.configuration.persistance.GamePersistanceStrings [GamePersistanceStrings])
    (. (super) (__init__ (. (GamePersistanceStrings.getInstance) SAVED_GAME_CONFIGURATION_RECORD_ID)))
    None))

(defn _GameConfigurationPersistanceSingleton_GAME_PERSISTANCE []
  (return (GameConfigurationPersistanceSingleton)))

(lazy_static GameConfigurationPersistanceSingleton "GAME_PERSISTANCE" _GameConfigurationPersistanceSingleton_GAME_PERSISTANCE)

