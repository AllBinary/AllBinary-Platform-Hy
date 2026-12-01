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
; package org.allbinary.game.resource
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ResourceLoadingLevelFactory []
  (setv #^ ResourceLoadingLevelFactory instance None)
  (defn _init_fields [self]
    (setv self.LOAD_EARLY (ResourceLoadingLevel "Load Early" 2147483647))
    (setv self.LOAD_TOUCH (ResourceLoadingLevel "Load Touch" (- 2147483647 1)))
    (setv self.LOAD_GAME (ResourceLoadingLevel "Load Game" (- 2147483647 2)))
    (setv self.LEVEL (ResourceLoadingLevel "Level" (- 2147483647 99)))
    (setv self.MAX_LEVEL (ResourceLoadingLevel "Max Level" (- 2147483647 100)))
    (setv self.LOAD_ALL (ResourceLoadingLevel "Load All" (- 1)))
    (setv self.RESOURCE_LOADING_LEVEL_ARRAY [self.LOAD_ALL self.MAX_LEVEL self.LEVEL self.LOAD_GAME self.LOAD_TOUCH self.LOAD_EARLY])
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ResourceLoadingLevelFactory.instance))
  (defn getLevelString [self level]
    (for [index (range 0 (len self.RESOURCE_LOADING_LEVEL_ARRAY))]
      (when (= level (. (get self.RESOURCE_LOADING_LEVEL_ARRAY index) (getLevel)))
        (return (. (get self.RESOURCE_LOADING_LEVEL_ARRAY index) (getName)))))
    (return (str level))))

(import org.allbinary.game.resource.ResourceLoadingLevel [ResourceLoadingLevel])
(defn _ResourceLoadingLevelFactory_instance []
  (return (ResourceLoadingLevelFactory)))

(lazy_static ResourceLoadingLevelFactory "instance" _ResourceLoadingLevelFactory_instance)

