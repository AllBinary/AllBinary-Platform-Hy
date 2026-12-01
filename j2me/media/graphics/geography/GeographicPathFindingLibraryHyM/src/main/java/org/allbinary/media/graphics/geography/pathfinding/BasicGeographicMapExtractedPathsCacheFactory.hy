; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.cache.BaseBasicArrayListCache [BaseBasicArrayListCache])
(defclass [java_inherited_overloads] BasicGeographicMapExtractedPathsCacheFactory [BaseBasicArrayListCache]
  (setv #^ BasicGeographicMapExtractedPathsCacheFactory instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "maxConcurrentPaths" 0))
    (. (vars self) (setdefault "maxPaths" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "maxConcurrentPaths" (vars self))
      (setv self.maxConcurrentPaths 0))
    (when (not-in "maxPaths" (vars self))
      (setv self.maxPaths 0))
    None)
  (defn [staticmethod] getInstance []
    (return BasicGeographicMapExtractedPathsCacheFactory.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn init [self maxConcurrentPaths maxPaths]
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (when (!= maxConcurrentPaths self.maxConcurrentPaths)
      (for [index (range maxConcurrentPaths (- self.maxConcurrentPaths 1) (- 1))]
        (self.list_.add (BasicArrayListS maxPaths)))
      (setv self.maxConcurrentPaths maxConcurrentPaths))
    (setv self.maxPaths maxPaths)
    None)
  (defn getPaths [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (if (> (self.list_.size) 0)
      (return (self.list_.removeAt 0))
      (return (BasicArrayListS self.maxPaths)))
    None)
  (defn release [self list_]
    (import org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathCacheFactory [BasicGeographicMapExtractedPathCacheFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (for [index (range (- (list_.size) 1) (- 0 1) (- 1))]
      (. (BasicGeographicMapExtractedPathCacheFactory.getInstance) (release (list_.get index))))
    (list_.clear)
    (self.list_.add list_)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListS import BasicArrayListS
(defn _BasicGeographicMapExtractedPathsCacheFactory_instance []
  (return (BasicGeographicMapExtractedPathsCacheFactory)))

(lazy_static BasicGeographicMapExtractedPathsCacheFactory "instance" _BasicGeographicMapExtractedPathsCacheFactory_instance)

