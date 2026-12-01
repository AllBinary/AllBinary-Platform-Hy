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
(import org.allbinary.game.resource.ResourceRelativeRelationshipFactoryInterface [ResourceRelativeRelationshipFactoryInterface])
(defclass ResourceRelativeRelationshipFactory [ResourceRelativeRelationshipFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    (when (not-in "initialized" (vars self))
      (setv self.initialized False))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self level]
    (self.setInitialized True)
    None)
  (defn getResourceRelativeRelationshipList [self resource]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv listCanBeNull (self.hashtable.get resource))
    (when (is listCanBeNull None)
      (return (self.basicArrayListUtil.getImmutableInstance)))
    (return listCanBeNull))
  (defn addResourceRelativeRelationship [self resource hardPoint]
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv list_ (self.getResourceRelativeRelationshipList resource))
    (when (= list_ (self.basicArrayListUtil.getImmutableInstance))
      (setv list_ (BasicArrayListD)))
    (list_.add hardPoint)
    (self.hashtable.put resource list_)
    None)
  (defn isLoadingLevel [self level]
    (return False))
  (defn isFeature [self]
    (return False))
  (defn setInitialized [self initialized]
    (setv self.initialized initialized)
    None)
  (defn isInitialized [self]
    (return self.initialized)))

; from org.allbinary.graphics.RelativeRelationship import RelativeRelationship
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil

