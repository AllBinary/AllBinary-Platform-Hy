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
; package org.allbinary.logic.visual.transform.template.util
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TransformTemplateCustomizerUtil []
  (setv #^ TransformTemplateCustomizerUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "CUSTOMIZER_NAME" (vars self))
      (setv self.CUSTOMIZER_NAME None))
    (when (not-in "BODY_VIEWNAMEKEY" (vars self))
      (setv self.BODY_VIEWNAMEKEY None))
    (when (not-in "TITLE_VIEWNAMEKEY" (vars self))
      (setv self.TITLE_VIEWNAMEKEY None))
    (when (not-in "GLOBALS_NEW" (vars self))
      (setv self.GLOBALS_NEW None))
    (when (not-in "GLOBALS_INSERT" (vars self))
      (setv self.GLOBALS_INSERT None))
    (when (not-in "GLOBALS_DELETE" (vars self))
      (setv self.GLOBALS_DELETE None))
    (when (not-in "GLOBALS_EDIT" (vars self))
      (setv self.GLOBALS_EDIT None))
    (when (not-in "GLOBALS_UPDATE" (vars self))
      (setv self.GLOBALS_UPDATE None))
    None)
  (defn [staticmethod] getInstance []
    (return TransformTemplateCustomizerUtil.instance))
  (defn __init__ [self]
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData [CustomizerTransformInfoData])
    (import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData [BodyData])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData [TitleData])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (setv commonStrings (CommonStrings.getInstance))
    (setv SPACE (. (CommonSeps.getInstance) SPACE))
    (setv self.CUSTOMIZER_NAME (+ SPACE (str CustomizerTransformInfoData.NAME)))
    (setv self.BODY_VIEWNAMEKEY (+ SPACE (str (. (BodyData.getInstance) VIEWNAMEKEY))))
    (setv self.TITLE_VIEWNAMEKEY (+ SPACE (str (. (TitleData.getInstance) VIEWNAMEKEY))))
    (setv self.GLOBALS_NEW (+ (str GLOBALS2.NEW) SPACE))
    (setv self.GLOBALS_INSERT (+ (str commonStrings.INSERT) SPACE))
    (setv self.GLOBALS_DELETE (+ (str commonStrings.DELETE) SPACE))
    (setv self.GLOBALS_EDIT (+ (str GLOBALS2.EDIT) SPACE))
    (setv self.GLOBALS_UPDATE (+ (str commonStrings.UPDATE) SPACE))
    None)
  (defn getPageNameHack [self viewName storeName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv SPACE (. (CommonSeps.getInstance) SPACE))
    (setv ONE_EMPTY_STRING_ARRAY (. (StringUtil.getInstance) ONE_EMPTY_STRING_ARRAY))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put [(+ viewName SPACE)] ONE_EMPTY_STRING_ARRAY)
    (hashMap.put [(+ storeName SPACE)] ONE_EMPTY_STRING_ARRAY)
    (hashMap.put [self.CUSTOMIZER_NAME] ONE_EMPTY_STRING_ARRAY)
    (hashMap.put [self.BODY_VIEWNAMEKEY] ONE_EMPTY_STRING_ARRAY)
    (hashMap.put [self.TITLE_VIEWNAMEKEY] ONE_EMPTY_STRING_ARRAY)
    (hashMap.put [self.GLOBALS_NEW] ONE_EMPTY_STRING_ARRAY)
    (hashMap.put [self.GLOBALS_INSERT] ONE_EMPTY_STRING_ARRAY)
    (hashMap.put [self.GLOBALS_DELETE] ONE_EMPTY_STRING_ARRAY)
    (hashMap.put [self.GLOBALS_EDIT] ONE_EMPTY_STRING_ARRAY)
    (hashMap.put [self.GLOBALS_UPDATE] ONE_EMPTY_STRING_ARRAY)
    (setv replace None)
    (setv rootViewName (replace.all viewName))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "RootViewName for ObjectConfig: " rootViewName) self "getPageNameHack"))
    (return rootViewName)))

; from java.util.HashMap import HashMap
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData import CustomizerTransformInfoData
; from org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData import BodyData
; from org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData import TitleData
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _TransformTemplateCustomizerUtil_instance []
  (return (TransformTemplateCustomizerUtil)))

(lazy_static TransformTemplateCustomizerUtil "instance" _TransformTemplateCustomizerUtil_instance)

