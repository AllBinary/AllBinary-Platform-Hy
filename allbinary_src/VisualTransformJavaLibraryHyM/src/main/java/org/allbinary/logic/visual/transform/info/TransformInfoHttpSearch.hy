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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.visual.transform.info.TransformInfoHttp [TransformInfoHttp])
(defclass [java_inherited_overloads] TransformInfoHttpSearch [TransformInfoHttp]
  (defn __init__ [self #^ SearchRequest searchRequest]
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__ (searchRequest.getPropertiesHashMap) (searchRequest.getPageContext)))
    (if (is-not (. (searchRequest.getStoreFront) (getName)) None)
      (self.setStoreName (. (searchRequest.getStoreFront) (getName)))
      (self.setStoreName (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv dataFileName (searchRequest.getXslFile))
    (self.setTemplateFile dataFileName)
    None)
  (defn getPath [self]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (URLGLOBALS.getMainPath))
    (stringBuffer.append (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH))
    (stringBuffer.append (self.getStoreName))
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (return (str stringBuffer)))
  (defn getTemplateFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath (self.getPath) (self.getTemplateFile))))
  (defn getObjectConfigFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath (self.getPath) (self.getObjectConfigFile))))
  (defn getDataFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath (self.getPath) (self.getDataFile)))))

; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil

