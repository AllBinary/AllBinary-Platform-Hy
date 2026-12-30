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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CloudStreamUtil []
  (setv #^ CloudStreamUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CloudStreamUtil.instance))
  (defn getFile [self #^ AbFile file]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv inputStream (AbFileInputStream.createFromAbFile file))
    (setv available (inputStream.available))
    (when (> available 0)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Cloud File Bytes: " (str available)) self "processRequest()")))
    (return inputStream))
  (defn getFileAnyWhere [self #^ AbFile file]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv inputStream (AbFileLocalInputStream file))
    (setv available (inputStream.available))
    (if (> available 0)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Local File Bytes: " (str available)) self "processRequest()"))
      (do
        (setv inputStream (AbFileInputStream.createFromAbFile file))
        (setv available (inputStream.available))
        (when (> available 0)
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
            (self.logUtil.putF (+ "Cloud File Bytes: " (str available)) self "processRequest()")))))
    (return inputStream))
  (defn getFileLocal [self #^ AbFile file]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv inputStream (AbFileLocalInputStream file))
    (setv available (inputStream.available))
    (when (> available 0)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Local File Bytes: " (str available)) self "processRequest()")))
    (return inputStream)))

; from java.io.InputStream import InputStream
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _CloudStreamUtil_instance []
  (return (CloudStreamUtil)))

(lazy_static CloudStreamUtil "instance" _CloudStreamUtil_instance)

