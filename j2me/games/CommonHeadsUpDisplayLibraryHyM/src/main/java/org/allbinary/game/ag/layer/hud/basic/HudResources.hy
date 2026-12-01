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
; package org.allbinary.game.ag.layer.hud.basic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HudResources []
  (setv #^ HudResources instance None)
  (defn _init_fields [self]
    (setv self.RESOURCE_LIFE "/hud_life_10_by_10.png")
    (setv self.RESOURCE_HEALTH "/hud_health_10_by_10.png")
    None)
  (defn [staticmethod] getInstance []
    (return HudResources.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _HudResources_instance []
  (return (HudResources)))

(lazy_static HudResources "instance" _HudResources_instance)

