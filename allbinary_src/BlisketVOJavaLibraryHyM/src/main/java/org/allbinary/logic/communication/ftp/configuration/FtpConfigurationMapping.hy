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
; package org.allbinary.logic.communication.ftp.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(defclass FtpConfigurationMapping [TableMappingInterface]
  (defn _init_fields [self]
    (when (not-in "ftpConfigurationInterface" (vars self))
      (setv self.ftpConfigurationInterface None))
    None)
  (defn __init__ [self #^ FtpConfigurationInterface ftpConfigurationInterface]
    (__class__._init_fields self)
    (setv self.ftpConfigurationInterface ftpConfigurationInterface)
    None)
  (defn toHashMap [self]
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put FtpConfigurationData.SERVER (self.ftpConfigurationInterface.getServer))
    (hashMap.put FtpConfigurationData.USERNAME (self.ftpConfigurationInterface.getUserName))
    (hashMap.put FtpConfigurationData.PASSWORD (self.ftpConfigurationInterface.getPassword))
    (hashMap.put FtpConfigurationData.PATH (self.ftpConfigurationInterface.getPath))
    (return hashMap))
  (defn getKey [self]
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (return FtpConfigurationData.NAME))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (vector.add (self.ftpConfigurationInterface.getServer))
    (vector.add (self.ftpConfigurationInterface.getUserName))
    (vector.add (self.ftpConfigurationInterface.getPassword))
    (vector.add (self.ftpConfigurationInterface.getPath))
    (return vector)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil

