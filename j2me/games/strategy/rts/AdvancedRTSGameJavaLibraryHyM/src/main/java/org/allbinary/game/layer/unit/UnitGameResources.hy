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
; package org.allbinary.game.layer.unit
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.resources.BasicGameResources [BasicGameResources])
(defclass [java_inherited_overloads] UnitGameResources [BasicGameResources]
  (setv #^ str ICON "_icon")
  (setv #^ str BUILD "_build")
  (setv #^ str DESTROY "_destroy")
  (setv #^ str ICON_BUILD None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "NAME" None))
    (. (vars self) (setdefault "RESOURCE_ICON_ANIMATION" None))
    (. (vars self) (setdefault "RESOURCE_ICON_BUILD" None))
    (. (vars self) (setdefault "RESOURCE_ICON" None))
    (. (vars self) (setdefault "ICON_SIZE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.NAME (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.RESOURCE_ICON_ANIMATION (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.RESOURCE_ICON_BUILD (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.RESOURCE_ICON (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.ICON_SIZE "_64_by_64.png")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn append [self ROOT sizeString]
    (import org.allbinary.game.layer.resources.GameGraphicsResourceUtil [GameGraphicsResourceUtil])
    (java_super_call (super) "append" ROOT sizeString)
    (setv string (. (GameGraphicsResourceUtil.getInstance) (getName)))
    (BasicGameResources.stringBuffer.delete 0 (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length BasicGameResources.stringBuffer)))
    (BasicGameResources.stringBuffer.append ROOT)
    (BasicGameResources.stringBuffer.append UnitGameResources.DESTROY)
    (BasicGameResources.stringBuffer.append string)
    (BasicGameResources.stringBuffer.append sizeString)
    (setv self.RESOURCE_DESTROY (str BasicGameResources.stringBuffer))
    (BasicGameResources.stringBuffer.delete 0 (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length BasicGameResources.stringBuffer)))
    (BasicGameResources.stringBuffer.append UnitGameResources.ICON)
    (BasicGameResources.stringBuffer.append ROOT)
    (setv self.RESOURCE_ICON_ANIMATION (str BasicGameResources.stringBuffer))
    (BasicGameResources.stringBuffer.delete 0 (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length BasicGameResources.stringBuffer)))
    (BasicGameResources.stringBuffer.append ROOT)
    (BasicGameResources.stringBuffer.append UnitGameResources.ICON)
    (BasicGameResources.stringBuffer.append string)
    (BasicGameResources.stringBuffer.append self.ICON_SIZE)
    (setv self.RESOURCE_ICON (str BasicGameResources.stringBuffer))
    (BasicGameResources.stringBuffer.delete 0 (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length BasicGameResources.stringBuffer)))
    (BasicGameResources.stringBuffer.append ROOT)
    (BasicGameResources.stringBuffer.append UnitGameResources.ICON_BUILD)
    (BasicGameResources.stringBuffer.append string)
    (BasicGameResources.stringBuffer.append self.ICON_SIZE)
    (setv self.RESOURCE_ICON_BUILD (str BasicGameResources.stringBuffer))
    None)
  (defn getString [self]
    (import org.allbinary.game.layer.resources.GameGraphicsResourceUtil [GameGraphicsResourceUtil])
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (import org.allbinary.game.configuration.feature.GraphicsFeatureFactory [GraphicsFeatureFactory])
    (if (java_predicate AndroidUtil "isAndroid")
      (return (. (GameGraphicsResourceUtil.getInstance) (getStringForFeature (. (GraphicsFeatureFactory.getInstance) SPRITE_QUARTER_ROTATION_GRAPHICS))))
      (return (java_super_call (super) "getString")))
    None))

; from org.allbinary.game.layer.resources.GameGraphicsResourceUtil import GameGraphicsResourceUtil
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _UnitGameResources_ICON_BUILD []
  (return (+ "_icon" (str UnitGameResources.BUILD))))

(lazy_static UnitGameResources "ICON_BUILD" _UnitGameResources_ICON_BUILD)

