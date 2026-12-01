; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
;AndroidToJ2ME
(defclass J2SEUtil []
  (setv #^ J2SEUtil instance None)
  (defn [staticmethod] getInstance []
    (return J2SEUtil.instance))
  (defn getHashMapAsArray [self hashMap]
    (import java.util.HashMap [HashMap])
    (setv objectArray (. (hashMap.keySet) (toArray)))
    (return objectArray))
  (defn getMapAsArray [self map]
    (import java.util.Map [Map])
    (setv objectArray (. (map.keySet) (toArray)))
    (return objectArray))
  (defn getSetAsArray [self set]
    (import java.util.Set [Set])
    (setv objectArray (set.toArray))
    (return objectArray)))

; from java.util.HashMap import HashMap
; from java.util.Map import Map
; from java.util.Set import Set
(defn _J2SEUtil_instance []
  (return (J2SEUtil)))

(lazy_static J2SEUtil "instance" _J2SEUtil_instance)

