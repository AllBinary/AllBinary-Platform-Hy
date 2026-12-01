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
; package org.allbinary.business.init
(import __future__ [annotations])
(defclass LicenseInitInfo []
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.id (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.serverList (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getLicenseId [self]
    (return self.id))
  (defn getServer [self index]
    (return (self.serverList.get index)))
  (defn getNumberOfServers [self]
    (return (self.serverList.size)))
  (defn setLicenseId [self value]
    (setv self.id value)
    None)
  (defn clearServers [self]
    (self.serverList.clear)
    None)
  (defn setServer [self value index]
    (self.serverList.addAt index value)
    None)
  (defn addServer [self value]
    (self.serverList.add value)
    None)
  (defn getServerList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.serverList))
  (defn setServerList [self servers]
    (import org.allbinary.debug.DebugFactory [DebugFactory])
    (import org.allbinary.debug.NoDebug [NoDebug])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (when (= (DebugFactory.getInstance) (NoDebug.getInstance))
      (setv self.serverList servers))
    None))

; from org.allbinary.debug.DebugFactory import DebugFactory
; from org.allbinary.debug.NoDebug import NoDebug
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

