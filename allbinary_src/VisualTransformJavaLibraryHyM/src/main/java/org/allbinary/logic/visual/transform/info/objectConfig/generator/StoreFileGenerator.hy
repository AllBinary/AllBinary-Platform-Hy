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
; package org.allbinary.logic.visual.transform.info.objectConfig.generator
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator [TransformInfoObjectConfigGenerator])
(defclass [java_inherited_overloads] StoreFileGenerator [TransformInfoObjectConfigGenerator]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "output" None))
    (. (vars self) (setdefault "fileAbPath" None))
    (. (vars self) (setdefault "file" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "output" (vars self))
      (setv self.output None))
    (when (not-in "fileAbPath" (vars self))
      (setv self.fileAbPath None))
    (when (not-in "file" (vars self))
      (setv self.file None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.io.InputOutputTypeData [InputOutputTypeData])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface [TransformInfoHttpStoreInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfosData [TransformInfosData])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv httpTransformInfoInterface transformInfoInterface)
    (setv weblisketSession (WeblisketSession (httpTransformInfoInterface.getPropertiesHashMap) (httpTransformInfoInterface.getPageContext)))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (URLGLOBALS.getWebappPath))
    (stringBuffer.append (weblisketSession.getStoreName))
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (setv abPath (AbPath (str stringBuffer) (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv fileName (. (httpTransformInfoInterface.getPropertiesHashMap) (get (. (InputOutputTypeData.getInstance) FILE))))
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (stringValidationUtil.isEmpty fileName)
      (setv transformInfoHttpStoreInterface transformInfoInterface)
      (setv fileName (java_substring (transformInfoInterface.getName) (if (and (<= (setx _jw (+ (len (transformInfoHttpStoreInterface.getStoreName)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (setv outputMappingHashMap (. (StdUtil.getInstance) (createHashMap)))
      (outputMappingHashMap.put (. (TransformInfosData.getInstance) PREVIEW) "Preview")
      (outputMappingHashMap.put (. (TransformInfosData.getInstance) SMALL_PREVIEW) "SmallPreview")
      (outputMappingHashMap.put (. (CommonSeps.getInstance) SPACE) (. (StringUtil.getInstance) EMPTY_STRING))
      (setv replace (Replace outputMappingHashMap))
      (setv fileName (replace.all fileName)))
    (when (stringValidationUtil.isEmpty fileName)
      (raise (Exception "TransformInfoObjectConfigGenerator FileName Not Specified")))
    (setv tempOutput (. (httpTransformInfoInterface.getPropertiesHashMap) (get (. (InputOutputTypeData.getInstance) NAME))))
    (when (stringValidationUtil.isEmpty tempOutput)
      (setv tempOutput (. (InputOutputTypeData.getInstance) DEFAULT)))
    (setv self.output tempOutput)
    (when (stringValidationUtil.isEmpty self.output)
      (raise (Exception "TransformInfoObjectConfigGenerator Output=extension Not Specified")))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append fileName)
    (stringBuffer.append (. (AbPathData.getInstance) EXTENSION_SEP))
    (stringBuffer.append self.output)
    (setv abPath (AbPath (str abPath) (str stringBuffer)))
    (setv self.fileAbPath abPath)
    (setv self.file (AbFile.createAbFileFromAbPath self.fileAbPath))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "File: " (if (is-not (setx _js (str self.fileAbPath)) None) _js "null")) self self.commonStrings.CONSTRUCTOR))
    None)
  (defn process [self #^ str input]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.file.FileUtil [FileUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF "Processing" self self.commonStrings.PROCESS))
    (when (not (self.file.exists))
      (self.file.createNewFile))
    (if (self.file.exists)
      (do
        (setv inputStream (ByteArrayInputStream (java_get_bytes input)))
        (. (FileUtil.getInstance) (write inputStream self.file)))
      (raise (Exception (+ "Could Not Create: " (if (is-not (setx _js (str self.fileAbPath)) None) _js "null")))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF "Processed" self self.commonStrings.PROCESS))
    (return (. (StringUtil.getInstance) EMPTY_STRING))))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.InputStream import InputStream
; from java.util.HashMap import HashMap
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.InputOutputTypeData import InputOutputTypeData
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileUtil import FileUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface import TransformInfoHttpStoreInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.TransformInfosData import TransformInfosData
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

