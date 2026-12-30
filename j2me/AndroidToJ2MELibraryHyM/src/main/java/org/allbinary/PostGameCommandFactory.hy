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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PostGameCommandFactory []
  (setv #^ PostGameCommandFactory instance None)
  (defn [staticmethod] getInstance []
    (return PostGameCommandFactory.instance))
  (defn addCommands [self #^ MyCanvas canvas]
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory [MultiPlayerGameFeatureFactory])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (setv operatingSystemInterface (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
    (setv gameCommandsFactory (GameCommandsFactory.getInstance))
    (when (not (java_predicate operatingSystemInterface "isOverScan"))
      (canvas.addCommand gameCommandsFactory.TOGGLE_KEYBOARD))
    (. (MultiPlayerGameFeatureFactory.getInstance) (addCommands canvas))
    None))

; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory import MultiPlayerGameFeatureFactory
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
(defn _PostGameCommandFactory_instance []
  (return (PostGameCommandFactory)))

(lazy_static PostGameCommandFactory "instance" _PostGameCommandFactory_instance)

