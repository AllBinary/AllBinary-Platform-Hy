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
; package org.allbinary.game.configuration.feature
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TouchFeatureFactory []
  (setv #^ TouchFeatureFactory instance None)
  (defn _init_fields [self]
    (setv self.TOUCH_ENABLED (TouchFeature "Touch Enabled"))
    (setv self.SHOW_SCREEN_BUTTONS (TouchFeature "Show"))
    (setv self.AUTO_HIDE_SHOW_SCREEN_BUTTONS (TouchFeature "Auto Hide (One Level)"))
    (setv self.HIDE_SCREEN_BUTTONS (TouchFeature "Hide"))
    None)
  (defn [staticmethod] getInstance []
    (return TouchFeatureFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(import org.allbinary.game.configuration.feature.TouchFeature [TouchFeature])
(defn _TouchFeatureFactory_instance []
  (return (TouchFeatureFactory)))

(lazy_static TouchFeatureFactory "instance" _TouchFeatureFactory_instance)

