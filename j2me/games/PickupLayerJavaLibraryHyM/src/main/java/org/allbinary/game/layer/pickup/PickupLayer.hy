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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer [MultiPlayerGameLayer])
(import org.allbinary.game.layer.pickup.PickedUpLayerInterface [PickedUpLayerInterface])
(import org.allbinary.game.layer.pickup.PickupableInterface [PickupableInterface])
(defclass [java_inherited_overloads] PickupLayer [#* (java_bases MultiPlayerGameLayer PickedUpLayerInterface PickupableInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "pickedUpLayerInterfaceFactoryInterface" None))
    (. (vars self) (setdefault "destroyed" False))
    (. (vars self) (setdefault "animationInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (setv self.pickedUpLayerInterfaceFactoryInterface CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY)
    (when (not-in "destroyed" (vars self))
      (setv self.destroyed False))
    (setv self.animationInterface (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    None)
  (defn __init__ [self #^ str name #^ RemoteInfo remoteInfo #^ int total #^ PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface #^ Animation animationInterface #^ Rectangle rectangle #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehaviorFactory [CollidableAlwaysPickupNeverCollideBehaviorFactory])
    (import org.allbinary.game.identification.BasicGroupFactory [BasicGroupFactory])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ remoteInfo (. (BasicGroupFactory.getInstance) NONE_ARRAY) name rectangle viewPosition))
    (__class__._init_fields self)
    (self.setCollidableInferface (. (CollidableAlwaysPickupNeverCollideBehaviorFactory.getInstance) (createBehavior)))
    (self.setLayerWidth 10)
    (self.setLayerHeight 10)
    (self.init pickedUpLayerInterfaceFactoryInterface animationInterface)
    None)
  (defn init [self #^ PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface #^ Animation animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (setv self.pickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface)
    (setv self.animationInterface animationInterface)
    (self.setDestroyed False)
    None)
  (defn initXYZ [self #^ int x #^ int y #^ int z]
    (self.setPosition x y z)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv viewPosition (self.getViewPosition))
    (setv viewX (viewPosition.getX))
    (setv viewY (viewPosition.getY))
    (self.animationInterface.paintXY graphics viewX viewY)
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv viewPosition (self.getViewPosition))
    (setv viewX (viewPosition.getX))
    (setv viewY (viewPosition.getY))
    (self.animationInterface.paintThreedXYZ graphics viewX viewY 3)
    None)
  (defn getPickedUpLayerInterfaceFactoryInterface [self]
    (return self.pickedUpLayerInterfaceFactoryInterface))
  (defn setPickedUp [self]
    (self.setDestroyed True)
    None)
  (defn isDestroyed [self]
    (return self.destroyed))
  (defn setDestroyed [self #^ bool destroyed]
    (import org.allbinary.game.combat.destroy.DestroyedLayerProcessor [DestroyedLayerProcessor])
    (setv self.destroyed destroyed)
    (when (java_predicate self "isDestroyed")
      (. (DestroyedLayerProcessor.getInstance) (add self)))
    None)
  (defn damage [self #^ int damage #^ int damageType]
    None)
  (defn getDamage [self #^ int damageType]
    (return 0))
  (defn set [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    (import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface [OpenGLSurfaceChangedInterface])
    (setv openGLSurfaceChangedInterface self.animationInterface)
    (openGLSurfaceChangedInterface.set gl)
    None))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehaviorFactory import CollidableAlwaysPickupNeverCollideBehaviorFactory
; from org.allbinary.game.combat.destroy.DestroyedLayerProcessor import DestroyedLayerProcessor
; from org.allbinary.game.identification.BasicGroupFactory import BasicGroupFactory
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.image.opengles.OpenGLSurfaceChangedInterface import OpenGLSurfaceChangedInterface
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
(import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])

