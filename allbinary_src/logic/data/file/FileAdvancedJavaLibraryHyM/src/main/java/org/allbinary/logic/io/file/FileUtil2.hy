; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.logic.io.file
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FileUtil2 []
  (setv #^ FileUtil2 instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.streamUtil (StreamUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return FileUtil2.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn loadFileAsList [self file max byteArray1]
    (import org.allbinary.logic.io.file.SimpleFileUtil [SimpleFileUtil])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv inputStream None)
    (try
      (setv inputStream (AbFileInputStream.createFromAbFile file))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.ADD e)))
    (return (. (SimpleFileUtil.getInstance) (loadFileAsList inputStream max byteArray1)))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbFileInputStream import AbFileInputStream
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _FileUtil2_instance []
  (return (FileUtil2)))

(lazy_static FileUtil2 "instance" _FileUtil2_instance)

