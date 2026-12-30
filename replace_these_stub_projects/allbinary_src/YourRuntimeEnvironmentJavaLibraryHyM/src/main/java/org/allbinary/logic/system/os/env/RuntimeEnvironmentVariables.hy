; Generated Code Do Not Modify
; package org.allbinary.logic.system.os.env
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.Runtime [Runtime])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import os)
(import platform)
(defclass RuntimeEnvironmentVariables []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getTest1 [self]
    (return (System.getProperty "java.java.home")))
  (defn getVariable [self #^ str var]
    (import java.util.Properties [Properties])
    (setv environmentVariables (self.get))
    (return (environmentVariables.getProperty var)))
  (defn get [self]
    (import java.io.BufferedReader [BufferedReader])
    (import java.io.InputStreamReader [InputStreamReader])
    (import java.util.Properties [Properties])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (import org.allbinary.logic.system.os.OperatingSystems [OperatingSystems])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv process None)
      (setv environmentVariables (Properties))
      (setv operatingSystemInterface (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
      (setv osName (operatingSystemInterface.getName))
      (setv linuxCommand "env")
      (setv windowsCommand "cmd.exe /c set")
      (setv solarisCommand linuxCommand)
      (setv operatingSystems (OperatingSystems.getInstance))
      (cond
        (= (java_compare_to osName operatingSystems.LINUX) 0)
          (setv process (. (Runtime.getRuntime) (exec_ linuxCommand)))
        (>= (osName.find operatingSystems.WINDOWS) 0)
          (setv process (. (Runtime.getRuntime) (exec_ windowsCommand)))
        (= (java_compare_to osName operatingSystems.SOLARIS) 0)
          (setv process (. (Runtime.getRuntime) (exec_ solarisCommand)))
        True
          (raise (Exception)))
      (setv processInputStreamReader (InputStreamReader (process.getInputStream)))
      (setv bufferedReader (BufferedReader processInputStreamReader))
      (setv keyValuePair None)
      (while (is-not (setx keyValuePair (bufferedReader.readLine)) None)
        (setv index (keyValuePair.find "="))
        (setv key (java_substring keyValuePair 0 index))
        (setv value (java_substring keyValuePair (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (environmentVariables.put key value))
      (return environmentVariables)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "get()" e))
        (return None)))
    None)
  (defn getTempDir [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return (System.getProperty "java.io.tmpdir"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getTempDir()" e))
        (return None)))
    None)
  (defn getLibraryPath [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return (System.getProperty "java.library.path"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getLibraryPath()" e))
        (return None)))
    None)
  (defn getClassPath [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return (System.getProperty "java.class.path"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getClassPath()" e))
        (return None)))
    None)
  (defn updateLibraryPath [self #^ str libPath]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv existingPath (self.getLibraryPath))
      (System.setProperty "java.library.path" (+ (if (is-not libPath None) libPath "null") ":" (if (is-not existingPath None) existingPath "null")))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "updateLibraryPath()" e))))
    None)
  (defn getUserHome [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return (System.getProperty "user.home"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getUserHome()" e))
        (return None)))
    None)
  (defn getUserDir [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return (System.getProperty "user.dir"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getUserDir()" e))
        (return None)))
    None)
  (defn set [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      None
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "get()" e))))
    None)
  (defn setVariable [self #^ str var #^ str val]
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (import org.allbinary.logic.system.os.OperatingSystems [OperatingSystems])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv process None)
      (setv operatingSystemInterface (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
      (setv operatingSystems (OperatingSystems.getInstance))
      (setv osName (operatingSystemInterface.getName))
      (setv windowsCommand (+ "cmd.exe /c set" (if (is-not var None) var "null") "=" (if (is-not val None) val "null")))
      (cond
        (= (java_compare_to osName operatingSystems.LINUX) 0)
          (raise (Exception))
        (>= (osName.find operatingSystems.WINDOWS) 0)
          (setv process (. (Runtime.getRuntime) (exec_ windowsCommand)))
        (= (java_compare_to osName operatingSystems.SOLARIS) 0)
          (raise (Exception))
        True
          (raise (Exception)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "setVariable()" e))))
    None))

; from java.io.BufferedReader import BufferedReader
; from java.io.InputStreamReader import InputStreamReader
; from java.util.Properties import Properties
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
; from org.allbinary.logic.system.os.OperatingSystems import OperatingSystems
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

