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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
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
  (defn findAll [self #^ str path]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (self.logUtil.putF self.commonStrings.START self "findAll")
      (return ((if (= (. (type self.subDirectory) __name__) "SubDirectory") (getattr self.subDirectory "search_j2_2" self.subDirectory.search) self.subDirectory.search) WeblisketFinder.KEY (AbFile.createAbFile path)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "findAll" e)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "findAll" e))
        (return None)))
    None)
  (defn getInstallationPath [self #^ AbFile file]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (try
      (setv filePath (file.getPath))
      (setv end (filePath.find WeblisketFinder.KEY))
      (when (< end 0)
        (return None))
      (return (java_substring filePath 0 end))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstallationPath" e))
        (return None)))
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringUtil (StringUtil.getInstance))
    (setv vector (. (WeblisketFinder.getInstance) (findAll stringUtil.EMPTY_STRING)))
    (print (str (vector.size)))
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

