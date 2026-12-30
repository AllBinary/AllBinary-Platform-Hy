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
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.ItemPaintable [ItemPaintable])
(defclass [java_inherited_overloads] LockablePaintable [ItemPaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animation" None))
    (. (vars self) (setdefault "lockedIndex" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.logic.system.security.licensing.LockedResources [LockedResources])
    (setv self.animation (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get (. (LockedResources.getInstance) LOCKED_DEMO_GAME_FEATURE_RESOURCE)) (getInstance 0)))
    (when (not-in "lockedIndex" (vars self))
      (setv self.lockedIndex 0))
    None)
  (defn __init__ [self #^ int lockedIndex]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.lockedIndex lockedIndex)
    None)
  (defn paint [self #^ Graphics graphics #^ int currentIndex #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.logic.system.security.licensing.LockedUtil [LockedUtil])
    (when (and (java_predicate (LockedUtil.getInstance) "isLocked") (>= currentIndex (self.getLockedIndex)))
      (. (self.getAnimation) (paintXY graphics x y)))
    None)
  (defn getLockedIndex [self]
    (return self.lockedIndex))
  (defn getAnimation [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.animation)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.logic.system.security.licensing.LockedResources import LockedResources
; from org.allbinary.logic.system.security.licensing.LockedUtil import LockedUtil

