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
; package org.allbinary.game.configuration.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] GameInitializedEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "resourceLoadingLevel" None))
    (. (vars self) (setdefault "level" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (setv self.resourceLoadingLevel (. (ResourceLoadingLevelFactory.getInstance) LEVEL))
    (when (not-in "level" (vars self))
      (setv self.level 0))
    None)
  (defn __init__ [self #^ object anyType]
    (__class__._java_defaults self)
    (. (super) (__init__ anyType))
    (__class__._init_fields self)
    None)
  (defn setLevel [self #^ int level]
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (setv self.level level)
    (setv self.resourceLoadingLevel (. (ResourceLoadingLevelFactory.getInstance) LEVEL))
    None)
  (defn getLevel [self]
    (return self.level))
  (defn setResourceLoadingLevel [self #^ ResourceLoadingLevel resourceLoadingLevel]
    (import org.allbinary.game.resource.ResourceLoadingLevel [ResourceLoadingLevel])
    (setv self.resourceLoadingLevel resourceLoadingLevel)
    (setv self.level (self.resourceLoadingLevel.getLevel))
    None)
  (defn getResourceLoadingLevel [self]
    (import org.allbinary.game.resource.ResourceLoadingLevel [ResourceLoadingLevel])
    (return self.resourceLoadingLevel)))

; from org.allbinary.game.resource.ResourceLoadingLevel import ResourceLoadingLevel
; from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory

