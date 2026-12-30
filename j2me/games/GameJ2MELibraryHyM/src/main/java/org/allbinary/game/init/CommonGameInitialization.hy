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
; package org.allbinary.game.init
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.init.BaseGameInitialization [BaseGameInitialization])
(defclass [java_inherited_overloads] CommonGameInitialization [BaseGameInitialization]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonStrings" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self #^ (get list ResourceInitialization) resourceInitializationArray #^ int portion]
    (__class__._java_defaults self)
    (import org.allbinary.game.resource.ResourceInitialization [ResourceInitialization])
    (. (super) (__init__ resourceInitializationArray portion))
    (__class__._init_fields self)
    None)
  (defn init [self #^ AbeClientInformationInterface abeClientInformation #^ CommandListener commandListener #^ int level]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (java_super_call (super) "init" abeClientInformation commandListener level)
    (setv resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
    (when (and (not (java_predicate self "isGameInitialized")) (= level (resourceLoadingLevelFactory.LOAD_ALL.getLevel)))
      (self.setGameInitialized True)
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (. (SmallIntegerSingletonFactory.getInstance) (init))
      (progressCanvas.addNormalPortion 50 "Integers")
      (. (PointFactory.getInstance) (init))
      (progressCanvas.addNormalPortion 50 "Points")
      (AngleFactory.getInstance)
      (progressCanvas.addNormalPortion 50 "Angles")
      (self.initGame)
      (. (get self.resourceInitializationArray self.GAME_RESOURCES) (init)))
    (java_super_call (super) "resourceInitialization" level)
    None)
  (defn initGame [self]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED))))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.game.resource.ResourceInitialization import ResourceInitialization
; from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.string.CommonStrings import CommonStrings

