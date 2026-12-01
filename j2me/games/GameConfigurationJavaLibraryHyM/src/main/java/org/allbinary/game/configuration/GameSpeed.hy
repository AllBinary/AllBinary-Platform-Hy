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
; package org.allbinary.game.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameSpeed []
  (setv #^ GameSpeed instance None)
  (defn getSpeed [self]
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (setv speedGameConfiguration (. (GameConfigurationCentral.getInstance) SPEED))
    (return (+ (- (int (speedGameConfiguration.getMaxValue)) (int (speedGameConfiguration.getValue))) 1)))
  (defn getDelay [self]
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (setv speedGameConfiguration (. (GameConfigurationCentral.getInstance) SPEED))
    (return (* 19 (- (int (speedGameConfiguration.getMaxValue)) (int (speedGameConfiguration.getValue))))))
  (defn [staticmethod] getInstance []
    (return GameSpeed.instance)))

(defn _GameSpeed_instance []
  (return (GameSpeed)))

(lazy_static GameSpeed "instance" _GameSpeed_instance)

