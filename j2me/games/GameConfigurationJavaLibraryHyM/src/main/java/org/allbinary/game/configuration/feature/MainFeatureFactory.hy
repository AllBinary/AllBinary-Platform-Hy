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
(defclass MainFeatureFactory []
  (setv #^ MainFeatureFactory instance None)
  (defn _init_fields [self]
    (setv self.FULL_SCREEN (Feature "Full Screen"))
    (setv self.TITLE_BAR (Feature "Title Bar"))
    (setv self.STATIC (Feature "Static Dependent Feature"))
    (setv self.LOAD_ONDEMAND (Feature "Load OnDemand"))
    (setv self.LOAD_ALL (Feature "Load All"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return MainFeatureFactory.instance)))

(import org.allbinary.game.configuration.feature.Feature [Feature])
(defn _MainFeatureFactory_instance []
  (return (MainFeatureFactory)))

(lazy_static MainFeatureFactory "instance" _MainFeatureFactory_instance)

