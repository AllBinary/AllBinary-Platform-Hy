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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass LicenseInitInfo []
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.id (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.serverVector (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getLicenseId [self]
    (return self.id))
  (defn getServer [self #^ int index]
    (return (get self.serverVector.objectArray index)))
  (defn getNumberOfServers [self]
    (return (self.serverVector.size)))
  (defn setLicenseId [self #^ str value]
    (setv self.id value)
    None)
  (defn clearServers [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.serverVector (BasicArrayListD))
    None)
  (defn setServer [self #^ str value #^ int index]
    (self.serverVector.addAt index value)
    None)
  (defn addServer [self #^ str value]
    (self.serverVector.add value)
    None)
  (defn getServerList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.serverVector))
  (defn setServerList [self #^ BasicArrayList servers]
    (import org.allbinary.debug.DebugFactory [DebugFactory])
    (import org.allbinary.debug.NoDebug [NoDebug])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (when (is (DebugFactory.getInstance) (NoDebug.getInstance))
      (setv self.serverVector servers))
    None))

; from org.allbinary.debug.DebugFactory import DebugFactory
; from org.allbinary.debug.NoDebug import NoDebug
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

