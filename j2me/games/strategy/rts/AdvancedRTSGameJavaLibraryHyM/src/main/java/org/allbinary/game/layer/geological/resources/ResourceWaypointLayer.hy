; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer.geological.resources
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.waypoint.WaypointLayer [WaypointLayer])
(defclass [java_inherited_overloads] ResourceWaypointLayer [WaypointLayer]
  (defn __init__ [self #^ RemoteInfo remoteInfo #^ PathFindingLayerInterface parentLayer #^ (get list Group) groupInterface #^ str rootName #^ str name #^ AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface #^ ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface #^ Rectangle rectangle #^ int x #^ int y]
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (. (super) (__init__ remoteInfo parentLayer groupInterface rootName name animationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y))
    None)
  (defn createHudPaintable [self]
    (import org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintableSingleton [GeologicalResourceInfoHudPaintableSingleton])
    (import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
    (setv rtsLayerHudPaintable (GeologicalResourceInfoHudPaintableSingleton.getInstance))
    (rtsLayerHudPaintable.setBasicColorP (self.allBinaryGameLayerManagerP.getForegroundBasicColor))
    (rtsLayerHudPaintable.setRtsLayer self)
    (return rtsLayerHudPaintable))
  (defn getHudPaintable [self]
    (import org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintableSingleton [GeologicalResourceInfoHudPaintableSingleton])
    (import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
    (setv rtsLayerHudPaintable (GeologicalResourceInfoHudPaintableSingleton.getInstance))
    (return rtsLayerHudPaintable)))

; from org.allbinary.game.layer.SelectionHudPaintable import SelectionHudPaintable
; from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
; from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo

