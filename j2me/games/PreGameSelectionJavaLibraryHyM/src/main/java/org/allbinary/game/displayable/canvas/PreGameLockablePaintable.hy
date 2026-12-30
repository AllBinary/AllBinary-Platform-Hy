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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.LockablePaintable [LockablePaintable])
(defclass [java_inherited_overloads] PreGameLockablePaintable [LockablePaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "halfWidth" 0))
    (. (vars self) (setdefault "paintableForm" None))
    None)
  (defn _init_fields [self]
    (when (not-in "halfWidth" (vars self))
      (setv self.halfWidth 0))
    (when (not-in "paintableForm" (vars self))
      (setv self.paintableForm None))
    None)
  (defn __init__ [self #^ ScrollCurrentSelectionForm paintableForm #^ int lockedIndex]
    (__class__._java_defaults self)
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import org.allbinary.logic.system.security.licensing.LockedResources [LockedResources])
    (import org.allbinary.graphics.form.ScrollCurrentSelectionForm [ScrollCurrentSelectionForm])
    (. (super) (__init__ lockedIndex))
    (__class__._init_fields self)
    (setv self.paintableForm paintableForm)
    (setv self.halfWidth (java_divide (. (GameFeatureImageCacheFactory.getInstance) (getWithKey (. (LockedResources.getInstance) LOCKED_DEMO_GAME_FEATURE_RESOURCE)) (getWidth)) 2))
    None)
  (defn paint [self #^ Graphics graphics #^ int currentIndex #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.logic.system.security.licensing.LockedUtil [LockedUtil])
    (when (and (java_predicate (LockedUtil.getInstance) "isLocked") (>= (. (self.getPaintableForm) (getSelectedIndex)) (self.getLockedIndex)))
      (. (self.getAnimation) (paintXY graphics (- (. (self.getPaintableForm) (getDx)) self.halfWidth) (+ (. (self.getPaintableForm) (getDy)) 34))))
    None)
  (defn getPaintableForm [self]
    (import org.allbinary.graphics.form.ScrollCurrentSelectionForm [ScrollCurrentSelectionForm])
    (return self.paintableForm)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.image.GameFeatureImageCacheFactory import GameFeatureImageCacheFactory
; from org.allbinary.logic.system.security.licensing.LockedResources import LockedResources
; from org.allbinary.logic.system.security.licensing.LockedUtil import LockedUtil
; from org.allbinary.graphics.form.ScrollCurrentSelectionForm import ScrollCurrentSelectionForm

