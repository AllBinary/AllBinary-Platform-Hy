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
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass WeblisketFinder []
  (setv #^ WeblisketFinder instance None)
  (setv #^ str KEY "installerdata.dat")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.file.directory.SubDirectory [SubDirectory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.subDirectory (SubDirectory.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return WeblisketFinder.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn findAll [self path]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (self.logUtil.putF self.commonStrings.START self "findAll")
      (return (self.subDirectory.search WeblisketFinder.KEY (AbFile.createAbFile path)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "findAll" e)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "findAll" e))
        (return None)))
    None)
  (defn getInstallationPath [self file]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (try
      (setv filePath (file.getPath))
      (setv end (filePath.find WeblisketFinder.KEY))
      (when (< end 0)
        (return None))
      (return (cut filePath 0 end None))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstallationPath" e))
        (return None)))
    None)
  (defn [staticmethod] main [args]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringUtil (StringUtil.getInstance))
    (setv vector (. (WeblisketFinder.getInstance) (findAll stringUtil.EMPTY_STRING)))
    (print (vector.size))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.directory.SubDirectory import SubDirectory
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _WeblisketFinder_instance []
  (return (WeblisketFinder)))

(lazy_static WeblisketFinder "instance" _WeblisketFinder_instance)

