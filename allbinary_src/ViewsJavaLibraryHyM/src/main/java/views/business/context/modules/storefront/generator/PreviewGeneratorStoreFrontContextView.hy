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
; package views.business.context.modules.storefront.generator
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import views.business.context.modules.storefront.generator.GeneratorStoreFrontContextView [GeneratorStoreFrontContextView])
(defclass [java_inherited_overloads] PreviewGeneratorStoreFrontContextView [GeneratorStoreFrontContextView]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    None)
  (defn view [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfosData [TransformInfosData])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv httpTransformInfoInterface (self.getTransformInfoInterface))
      (. (httpTransformInfoInterface.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) PARTIAL) (+ (if (is-not (setx _js (. (CommonSeps.getInstance) SPACE)) None) _js "null") (if (is-not (setx _js (. (TransformInfosData.getInstance) PREVIEW)) None) _js "null"))))
      (return (self.view (. (TransformInfosData.getInstance) PREVIEW)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None)
  (setv _declared_view view)
  (defn view [self #* args #** kwargs]
    (when (and (= (+ (len args) (len kwargs)) 0) (or kwargs True))
      (return (__class__._declared_view self #* args #** kwargs)))
    (return (. (super) (view #* args #** kwargs)))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.TransformInfosData import TransformInfosData
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

