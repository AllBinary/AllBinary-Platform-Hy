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
; package org.allbinary.logic.communication.smtp.configuration.user.event
(import __future__ [annotations])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(defclass UserEmailEventsConfigurationMapping [TableMappingInterface]
  (defn _init_fields [self]
    (when (not-in "userEmailEventsConfigurationInterface" (vars self))
      (setv self.userEmailEventsConfigurationInterface None))
    None)
  (defn __init__ [self userEmailEventsConfigurationInterface]
    (__class__._init_fields self)
    (setv self.userEmailEventsConfigurationInterface userEmailEventsConfigurationInterface)
    None)
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (return hashMap))
  (defn getKey [self]
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData [UserEmailEventsConfigurationData])
    (return UserEmailEventsConfigurationData.NAME))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (return vector)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil

