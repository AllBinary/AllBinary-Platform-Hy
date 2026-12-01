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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PostGameCommandFactory []
  (setv #^ PostGameCommandFactory instance None)
  (defn [staticmethod] getInstance []
    (return PostGameCommandFactory.instance))
  (defn addCommands [self canvas]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory [MultiPlayerGameFeatureFactory])
    (. (MultiPlayerGameFeatureFactory.getInstance) (addCommands canvas))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory import MultiPlayerGameFeatureFactory
(defn _PostGameCommandFactory_instance []
  (return (PostGameCommandFactory)))

(lazy_static PostGameCommandFactory "instance" _PostGameCommandFactory_instance)

