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
; package org.allbinary.game.layer.hud.basic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.layer.hud.basic.HealthGraphic [HealthGraphic])
(defclass [java_inherited_overloads] ImageHealthGraphic [HealthGraphic]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "image" None))
    None)
  (defn _init_fields [self]
    (when (not-in "image" (vars self))
      (setv self.image None))
    None)
  (defn __init__ [self animationInterface healthInterface location direction]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationInterface [AnimationInterface])
    (import org.allbinary.game.health.HealthInterface [HealthInterface])
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (. (super) (__init__ animationInterface healthInterface location direction))
    (__class__._init_fields self)
    (setv self.image (* [None] (self.healthInterface.getMaxHealth)))
    (setv imageCacheFactory (ImageCacheFactory.getInstance))
    (for [numOfHealth (range 0 (+ self.max 1))]
      (setv (get self.image numOfHealth) (imageCacheFactory.get self (+ numOfHealth (* 1 10)) 10)))
    (for [numOfHealth (range 0 (+ self.max 1))]
      (for [index (range 0 numOfHealth)]
        (self.animationInterface.paint (. (get self.image numOfHealth) (getGraphics)) (* numOfHealth 10) 0)))
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.Anchor [Anchor])
    (graphics.drawImage (get self.image self.max) self.x self.y Anchor.TOP_LEFT)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationInterface import AnimationInterface
; from org.allbinary.game.health.HealthInterface import HealthInterface
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.image.ImageCacheFactory import ImageCacheFactory

