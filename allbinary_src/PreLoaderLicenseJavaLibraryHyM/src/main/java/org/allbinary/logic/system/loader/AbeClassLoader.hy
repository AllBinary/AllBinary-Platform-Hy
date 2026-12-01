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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.ClassLoader [ClassLoader])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass [java_inherited_overloads] AbeClassLoader [ClassLoader]
  (setv #^ Map classes None)
  (setv #^ str PATH None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abCryptUtil" None))
    (. (vars self) (setdefault "LOAD_CLASS" None))
    (. (vars self) (setdefault "ENCRYPTED_EXTENSION" None))
    (. (vars self) (setdefault "key" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.system.security.AbCryptUtil [AbCryptUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abCryptUtil (AbCryptUtil.getInstance))
    (setv self.LOAD_CLASS "loadClass")
    (setv self.ENCRYPTED_EXTENSION (+ (str (. (AbPathData.getInstance) EXTENSION_SEP)) "abc"))
    (when (not-in "key" (vars self))
      (setv self.key None))
    None)
  (defn __init__ [self parent key]
    (__class__._java_defaults self)
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (. (super) (__init__ parent))
    (__class__._init_fields self)
    (setv self.key key)
    (setv AbeClassLoader.PATH (+ (str (URLGLOBALS.getWebappPath)) "WEB-INF/classes/"))
    None)
  (defn findLoadedClass1 [self name]
    (return (AbeClassLoader.classes.get name)))
  (defn loadClass_j1 [self name]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_loadClass_j1_unlocked") (__get__ self __class__)) name)))
    None)
  (defn _loadClass_j1_unlocked [self name]
    (return (self.loadClass name False)))
  (defn loadClass_j2 [self name resolve]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_loadClass_j2_unlocked") (__get__ self __class__)) name resolve)))
    None)
  (defn _loadClass_j2_unlocked [self name resolve]
    (import org.allbinary.logic.communication.log.LogBuffer [LogBuffer])
    (import org.allbinary.logic.communication.log.LogFactory [LogFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv loadedWith "findLoadedClass1")
    (setv logBuffer (LogBuffer))
    (try
      (setv myClass (self.findLoadedClass1 name))
      (if (is myClass None)
        (do
          (try
            (setv loadedWith "super.loadClass")
            (setv normalClass (java_super_call (super) "loadClass" name resolve))
            (when (is-not normalClass None)
              (return normalClass))
            (except [e ImportError]
              (logBuffer.add (LogFactory.getInstance (+ "Failed to Load Class: " name "\nwith: " loadedWith) self self.LOAD_CLASS e)))
            (except [e Exception]
              (logBuffer.add (LogFactory.getInstance (+ "Failed to Load Class: " name "\nwith: " loadedWith) self self.LOAD_CLASS e)))
            (except [e RuntimeError]
              (logBuffer.add (LogFactory.getInstanceF (+ "NoClassDefFoundError Failed Loaded Class: " name "\nwith: " loadedWith) self self.LOAD_CLASS))))
          (setv classBytes (self.loadClassBytesFromFile name))
          (when (is classBytes None)
            (raise (ImportError (+ "My Bytes not loaded for: " name "\nwith: " "loadClassBytes"))))
          (setv myClass (self.defineClass name classBytes 0 (len classBytes)))
          (when (is myClass None)
            (raise (ImportError (+ "My Class Not Defineable for: " name "\nwith: " "loadClassBytes"))))
          (AbeClassLoader.classes.put name myClass))
        (logBuffer.add (LogFactory.getInstanceF (+ "Already Loaded: " name "\nwith: " loadedWith) self self.LOAD_CLASS)))
      (self.resolveClass myClass)
      (return myClass)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
          (logBuffer.logAll)
          (self.logUtil.put (+ "Failure loading: " name "\nwith: " loadedWith) self self.LOAD_CLASS e))
        (return None)))
    None)
  (defn loadClass [self #* args]
    (setv implementation (__class__.__dict__.get (+ "loadClass_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (loadClass #* args))))
  (defn loadClassBytesFromFile [self name]
    (import java.io.FileInputStream [FileInputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv in_ None)
    (setv cname (. (StringUtil.getInstance) EMPTY_STRING))
    (try
      (setv cname (+ (str AbeClassLoader.PATH) (name.replace "." (. (AbPathData.getInstance) SEPARATORCHAR)) self.ENCRYPTED_EXTENSION))
      (setv in_ (FileInputStream cname))
      (setv decrypted (self.abCryptUtil.decrypt in_ self.key))
      (return decrypted)
      (except [e OSError]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
          (self.logUtil.put (+ "(Before LogBuffer Output) Failure loading Encrypted: " name " File: " cname) "AbeClassLoader" "loadClassBytes" e))
        (. (StreamUtil.getInstance) (close in_)))
      (except [e Exception]
        (setv loadedWith "loadClassBytes")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
          (self.logUtil.put (+ "(Before LogBuffer Output) Failed to Loaded Class: " name " File: " cname "\nwith: " loadedWith) self "loadClassBytes" e)))
      (except [e RuntimeError]
        (setv loadedWith "loadClassBytes")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
          (self.logUtil.putF (+ "(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " name " File: " cname "\nwith: " loadedWith) self "loadClassBytes"))))
    (return None))
  (defn oldLoadClass [self name resolve]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_oldLoadClass_unlocked") (__get__ self __class__)) name resolve)))
    None)
  (defn _oldLoadClass_unlocked [self name resolve]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv loadedWith "findLoadedClass1")
    (try
      (setv myClass (self.findLoadedClass1 name))
      (if (is myClass None)
        (do
          (try
            (setv loadedWith "super.loadClass")
            (setv normalClass (java_super_call (super) "loadClass" name resolve))
            (when (is-not normalClass None)
              (return normalClass))
            (except [e ImportError]
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADER))
                (self.logUtil.putF (+ "Failed Loaded Class: " name " with: " loadedWith) self self.LOAD_CLASS)))
            (except [e Exception]
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADER))
                (self.logUtil.putF (+ "Failed Loaded Class: " name " with: " loadedWith) self self.LOAD_CLASS)))
            (except [e RuntimeError]
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADER))
                (self.logUtil.putF (+ "Failed Loaded Class: " name " with: " loadedWith) self self.LOAD_CLASS))))
          (setv loadedWith "loadClassBytes")
          (setv classBytes (self.loadClassBytesFromFile name))
          (when (is classBytes None)
            (raise (ImportError (+ "Bytes not loaded for: " name))))
          (setv myClass (self.defineClass name classBytes 0 (len classBytes)))
          (when (is myClass None)
            (raise (ImportError (+ "Class Not Defineable for: " name))))
          (AbeClassLoader.classes.put name myClass))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADER))
          (self.logUtil.putF (+ "Already Loaded: " name " with: " loadedWith) self self.LOAD_CLASS)))
      (self.resolveClass myClass)
      (return myClass)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LOADERERROR))
          (self.logUtil.put (+ "Failure loading: " name) "AbeClassLoader" self.LOAD_CLASS e))
        (return None)))
    None))

; from java.io.FileInputStream import FileInputStream
; from java.io.IOException import IOException
; from java.util.Map import Map
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogBuffer import LogBuffer
; from org.allbinary.logic.communication.log.LogFactory import LogFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.AbCryptUtil import AbCryptUtil
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _AbeClassLoader_classes []
  (import java.util.Map [Map])
  (import org.allbinary.logic.StdUtil [StdUtil])
  (return (. (StdUtil.getInstance) (createHashMap))))

(lazy_static AbeClassLoader "classes" _AbeClassLoader_classes)

