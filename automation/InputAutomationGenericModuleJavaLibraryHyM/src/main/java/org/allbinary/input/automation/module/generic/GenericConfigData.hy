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
; package org.allbinary.input.automation.module.generic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GenericConfigData []
  (setv #^ str RELATIVE_PATH "./")
  (setv #^ str CONFIG_PATH "modules/configs/")
  (setv #^ str MODULE_RELATIVE_PATH None)
  (setv #^ str GAME_MODULE_RELATIVE_PATH None)
  (setv #^ str MMO_GAME_MODULE_RELATIVE_PATH None)
  (setv #^ str FREE_MMO_GAME_MODULE_RELATIVE_PATH "free/")
  (defn __init__ [self]
    None))

(defn _GenericConfigData_MODULE_RELATIVE_PATH []
  (return (+ (str (+ GenericConfigData.RELATIVE_PATH GenericConfigData.CONFIG_PATH)) "allbinary/input/automation/module/")))

(lazy_static GenericConfigData "MODULE_RELATIVE_PATH" _GenericConfigData_MODULE_RELATIVE_PATH)
(defn _GenericConfigData_GAME_MODULE_RELATIVE_PATH []
  (return (+ (str GenericConfigData.MODULE_RELATIVE_PATH) "game/")))

(lazy_static GenericConfigData "GAME_MODULE_RELATIVE_PATH" _GenericConfigData_GAME_MODULE_RELATIVE_PATH)
(defn _GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATH []
  (return (+ (str GenericConfigData.GAME_MODULE_RELATIVE_PATH) "mmog/")))

(lazy_static GenericConfigData "MMO_GAME_MODULE_RELATIVE_PATH" _GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATH)

