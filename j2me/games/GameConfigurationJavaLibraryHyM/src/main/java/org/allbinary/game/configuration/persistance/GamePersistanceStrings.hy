; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GamePersistanceStrings []
  (setv #^ GamePersistanceStrings instance None)
  (defn _init_fields [self]
    (setv self.SAVED_GAME_RECORD_ID "_SG")
    (setv self.SAVED_GAME_CONFIGURATION_RECORD_ID "_SGC")
    (setv self.DEFAULT_INPUT_MAPPING_RECORD_ID "_DIM")
    (setv self.SAVED_INPUT_CONFIGURATION_RECORD_ID "_SIC")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GamePersistanceStrings.instance)))

(defn _GamePersistanceStrings_instance []
  (return (GamePersistanceStrings)))

(lazy_static GamePersistanceStrings "instance" _GamePersistanceStrings_instance)

