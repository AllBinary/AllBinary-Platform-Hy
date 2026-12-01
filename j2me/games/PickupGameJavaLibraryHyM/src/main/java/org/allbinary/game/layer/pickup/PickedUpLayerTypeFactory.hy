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
; package org.allbinary.game.layer.pickup
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PickedUpLayerTypeFactory []
  (setv #^ PickedUpLayerTypeFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.NONE (PickedUpLayerType (. (StringUtil.getInstance) NULL_STRING)))
    (setv self.BEAM (PickedUpLayerType "BEAM"))
    (setv self.MINE (PickedUpLayerType "MINE"))
    (setv self.PROJECTILE (PickedUpLayerType "PROJECTILE"))
    (setv self.ENHANCEMENT (PickedUpLayerType "Enhancement"))
    (setv self.MORPH (PickedUpLayerType "Morph"))
    (setv self.PART (PickedUpLayerType "Part"))
    (setv self.HEAL (PickedUpLayerType "Heal"))
    (setv self.LIFE (PickedUpLayerType "Life"))
    (setv self.POINTS (PickedUpLayerType "Points"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PickedUpLayerTypeFactory.instance)))

; from org.allbinary.logic.string.StringUtil import StringUtil
(import org.allbinary.game.layer.pickup.PickedUpLayerType [PickedUpLayerType])
(defn _PickedUpLayerTypeFactory_instance []
  (return (PickedUpLayerTypeFactory)))

(lazy_static PickedUpLayerTypeFactory "instance" _PickedUpLayerTypeFactory_instance)

