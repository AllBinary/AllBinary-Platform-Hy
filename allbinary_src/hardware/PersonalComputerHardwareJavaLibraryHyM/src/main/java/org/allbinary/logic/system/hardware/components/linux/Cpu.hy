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
; package org.allbinary.logic.system.hardware.components.linux
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.system.hardware.components.interfaces.CpuInterface [CpuInterface])
(import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
(defclass Cpu [#* (java_bases CpuInterface HardwareComponentInterface)]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.CPUFILE "/proc/cpuinfo")
    (when (not-in "cpuHashMap" (vars self))
      (setv self.cpuHashMap None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn _constructor1 [self filePath]
    (__class__._init_fields self)
    (self.init filePath)
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    (self.init self.CPUFILE)
    None)
  (defn init_j1 [self filePath]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv lineNumberReader None)
    (try
      (self.init lineNumberReader filePath)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OS))
          (self.logUtil.put (str (. (StringMaker) (append "Cpu Data: ") (append (str self)))) self self.commonStrings.CONSTRUCTOR e))
        (raise e)))
    None)
  (defn init_j2 [self lineNumberReader filePath]
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (import org.allbinary.logic.io.file.directory.SubDirectory [SubDirectory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv fileReader (FileReader filePath))
      (setv lineNumberReader (LineNumberReader fileReader))
      (setv self.cpuHashMap (. (StdUtil.getInstance) (createHashMap)))
      (when (is lineNumberReader None)
        (setv fileVector (. (SubDirectory.getInstance) (search filePath (AbFile.createAbFile (. (FilePathData.getInstance) PATH_START)))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OS))
          (self.logUtil.putF (str (. (StringMaker) (append "Cpu File BasicArrayList Size: ") (appendint (fileVector.size)))) self self.commonStrings.CONSTRUCTOR))
        (when (not (java_predicate fileVector "isEmpty"))
          (setv file (fileVector.get 0))
          (setv lineNumberReader (LineNumberReader (FileReader (file.getPath))))))
      (when (is-not lineNumberReader None)
        (setv nextLine (lineNumberReader.readLine))
        (while (is-not nextLine None)
          (setv index (nextLine.find ":"))
          (when (>= index 0)
            (setv key (cut nextLine 0 index None))
            (setv valueIndex (+ index 1))
            (setv value (cut nextLine valueIndex (len nextLine) None))
            (when (>= (key.find (str CpuInfo.PROCESSOR)) 0)
              (self.cpuHashMap.put CpuInfo.PROCESSOR value))
            (when (>= (key.find (str CpuInfo.VENDORID)) 0)
              (self.cpuHashMap.put CpuInfo.VENDORID value))
            (when (>= (key.find (str CpuInfo.CPUFAMILY)) 0)
              (self.cpuHashMap.put CpuInfo.CPUFAMILY value))
            (when (>= (key.find (str CpuInfo.MODEL)) 0)
              (self.cpuHashMap.put CpuInfo.MODEL value))
            (when (>= (key.find (str CpuInfo.MODELNAME)) 0)
              (self.cpuHashMap.put CpuInfo.MODELNAME value))
            (when (>= (key.find (str CpuInfo.STEPPING)) 0)
              (self.cpuHashMap.put CpuInfo.STEPPING value))
            (when (>= (key.find (str CpuInfo.CPUMHZ)) 0)
              (self.cpuHashMap.put CpuInfo.CPUMHZ value))
            (when (>= (key.find (str CpuInfo.CACHESIZE)) 0)
              (self.cpuHashMap.put CpuInfo.CACHESIZE value)))
          (setv nextLine (lineNumberReader.readLine))))
      (finally
        (when (is-not lineNumberReader None)
          (lineNumberReader.close))))
    None)
  (defn init [self #* args]
    (setv implementation (__class__.__dict__.get (+ "init_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (init #* args))))
  (defn getProcessor [self]
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (return (self.cpuHashMap.get CpuInfo.PROCESSOR)))
  (defn getVendorId [self]
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (return (self.cpuHashMap.get CpuInfo.VENDORID)))
  (defn getCpuFamily [self]
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (return (self.cpuHashMap.get CpuInfo.CPUFAMILY)))
  (defn getModel [self]
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (return (self.cpuHashMap.get CpuInfo.MODEL)))
  (defn getModelName [self]
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (return (self.cpuHashMap.get CpuInfo.MODELNAME)))
  (defn getStepping [self]
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (return (self.cpuHashMap.get CpuInfo.STEPPING)))
  (defn getCpuSpeed [self]
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (return (self.cpuHashMap.get CpuInfo.CPUMHZ)))
  (defn getCacheSize [self]
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (return (self.cpuHashMap.get CpuInfo.CACHESIZE)))
  (defn compareTo_j1_1 [self cpuInterface]
    (return True))
  (defn compareTo_j1_2 [self componentInterface]
    (return True))
  (defn compareTo [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "CpuInterface")))))
      (return ((. (get __class__.__dict__ "compareTo_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "compareTo_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "compareTo_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (compareTo #* args))))
  (defn toString [self]
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.system.hardware.components.linux.CpuInfo [CpuInfo])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonLabels (CommonLabels.getInstance))
    (setv commonSeps (CommonSeps.getInstance))
    (setv stringMaker (StringMaker))
    (. (stringMaker.append (str CpuInfo.PROCESSOR)) (append commonLabels.COLON_SEP) (append (self.getProcessor)))
    (stringMaker.append commonSeps.NEW_LINE)
    (. (stringMaker.append (str CpuInfo.VENDORID)) (append commonLabels.COLON_SEP) (append (self.getVendorId)))
    (stringMaker.append commonSeps.NEW_LINE)
    (. (stringMaker.append (str CpuInfo.CPUFAMILY)) (append commonLabels.COLON_SEP) (append (self.getCpuFamily)))
    (stringMaker.append commonSeps.NEW_LINE)
    (. (stringMaker.append (str CpuInfo.MODEL)) (append commonLabels.COLON_SEP) (append (self.getModel)))
    (stringMaker.append commonSeps.NEW_LINE)
    (. (stringMaker.append (str CpuInfo.MODELNAME)) (append commonLabels.COLON_SEP) (append (self.getModelName)))
    (stringMaker.append commonSeps.NEW_LINE)
    (. (stringMaker.append (str CpuInfo.STEPPING)) (append commonLabels.COLON_SEP) (append (self.getStepping)))
    (stringMaker.append commonSeps.NEW_LINE)
    (. (stringMaker.append (str CpuInfo.CPUMHZ)) (append commonLabels.COLON_SEP) (append (self.getCpuSpeed)))
    (stringMaker.append commonSeps.NEW_LINE)
    (. (stringMaker.append (str CpuInfo.CACHESIZE)) (append commonLabels.COLON_SEP) (append (self.getCacheSize)))
    (return (str stringMaker)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.io.FileReader import FileReader
; from java.io.LineNumberReader import LineNumberReader
; from java.util.HashMap import HashMap
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.io.file.directory.SubDirectory import SubDirectory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.FileReader [FileReader])

