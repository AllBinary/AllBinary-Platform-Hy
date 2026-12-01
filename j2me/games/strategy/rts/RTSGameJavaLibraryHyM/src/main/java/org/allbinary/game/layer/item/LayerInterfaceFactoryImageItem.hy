; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.form.item.ABCustomImageItem [ABCustomImageItem])
(defclass [java_inherited_overloads] LayerInterfaceFactoryImageItem [ABCustomImageItem]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationArray" None))
    (. (vars self) (setdefault "layerInterfaceFactoryInterface" None))
    None)
  (defn _init_fields [self]
    (when (not-in "animationArray" (vars self))
      (setv self.animationArray None))
    (when (not-in "layerInterfaceFactoryInterface" (vars self))
      (setv self.layerInterfaceFactoryInterface None))
    None)
  (defn __init__ [self label img layout altText basicColor animationArray layerInterfaceFactoryInterface]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.layer.LayerInterfaceFactoryInterface [LayerInterfaceFactoryInterface])
    (. (super) (__init__ label img layout altText basicColor 0))
    (__class__._init_fields self)
    (setv self.animationArray animationArray)
    (setv self.layerInterfaceFactoryInterface layerInterfaceFactoryInterface)
    None)
  (defn getLayerInterfaceFactoryInterface [self]
    (import org.allbinary.layer.LayerInterfaceFactoryInterface [LayerInterfaceFactoryInterface])
    (return self.layerInterfaceFactoryInterface))
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintXY" graphics x y)
    (setv index (len self.animationArray))
    (while (>= (setx index (- index 1)) 0)
      (. (get self.animationArray index) (paintXY graphics x y)))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.layer.LayerInterfaceFactoryInterface import LayerInterfaceFactoryInterface

