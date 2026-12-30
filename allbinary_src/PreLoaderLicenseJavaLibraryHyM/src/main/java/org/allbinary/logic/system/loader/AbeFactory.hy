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
; package org.allbinary.logic.system.loader
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.ClassLoader [ClassLoader])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbeFactory []
  (setv #^ AbeFactory instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.useCustomLoader False)
    None)
  (defn [staticmethod] getInstance_j0 []
    (return AbeFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j2 [self #^ AbeClientInformationInterface abeClientInformation #^ str className]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (try
        (return ((self.getClass abeClientInformation className)))
        (except [e LicensingException]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
            (self.logUtil.put (+ "Failure for: " (if (is-not className None) className "null")) self "getInstance(classname)" e))
          (raise e))
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
            (self.logUtil.put (+ "Failure for: " (if (is-not className None) className "null")) self "getInstance(classname)" e))
          (return None))))
    None)
  (defn getInstance_j4 [self #^ AbeClientInformationInterface abeClientInformation #^ str className #^ (get list type) classes #^ (get list object) params]
    (import org.allbinary.logic.system.loader.WebappClassLoaderInfo [WebappClassLoaderInfo])
    (import org.allbinary.logic.system.loader.AbeClassLoader [AbeClassLoader])
    (import org.allbinary.logic.java.anyType.ConstructorUtil [ConstructorUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.AbKeys [AbKeys])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (setv constructor None)
      (try
        (setv parent (WebappClassLoaderInfo.getLoader))
        (if self.useCustomLoader
          (do
            (setv loader (AbeClassLoader parent (. (AbKeys.getInstance) (getKey abeClientInformation className))))
            (setv myClass (loader.loadClass className))
            (setv constructor (myClass.getConstructor classes))
            (return (constructor.newInstance params)))
          (do
            (setv myClass (parent.loadClass className))
            (setv constructor (myClass.getConstructor classes))
            (return (constructor.newInstance params))))
        (except [e LicensingException]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append "Failure for: ")
            (stringBuffer.append className)
            (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
            (stringBuffer.append (ConstructorUtil.view constructor (. (CommonSeps.getInstance) NEW_LINE)))
            (self.logUtil.put (str stringBuffer) self "getInstance(className,params)" e))
          (raise e))
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append "Failure for: ")
            (stringBuffer.append className)
            (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
            (stringBuffer.append (ConstructorUtil.view constructor (. (CommonSeps.getInstance) NEW_LINE)))
            (self.logUtil.put (str stringBuffer) self "getInstance(className,params)" e))
          (return None))))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args))))
  (defn getClass [self #^ AbeClientInformationInterface abeClientInformation #^ str className]
    (import org.allbinary.logic.system.loader.WebappClassLoaderInfo [WebappClassLoaderInfo])
    (import org.allbinary.logic.system.loader.AbeClassLoader [AbeClassLoader])
    (import org.allbinary.logic.system.security.AbKeys [AbKeys])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (try
        (setv parent (WebappClassLoaderInfo.getLoader))
        (if self.useCustomLoader
          (do
            (setv loader (AbeClassLoader parent (. (AbKeys.getInstance) (getKey abeClientInformation className))))
            (setv c (loader.loadClass className))
            (return c))
          (do
            (setv c (parent.loadClass className))
            (return c)))
        (except [e LicensingException]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
            (self.logUtil.put (+ "Failure for: " (if (is-not className None) className "null")) self "getClass(className)" e))
          (raise e))
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
            (self.logUtil.put (+ "Failure for: " (if (is-not className None) className "null")) self "getClass(className)" e))
          (return None))))
    None))

; from java.lang.reflect.Constructor import Constructor
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.anyType.ConstructorUtil import ConstructorUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.AbKeys import AbKeys
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.thread.SynchObject import SynchObject
(defn _AbeFactory_instance []
  (return (AbeFactory)))

(lazy_static AbeFactory "instance" _AbeFactory_instance)

