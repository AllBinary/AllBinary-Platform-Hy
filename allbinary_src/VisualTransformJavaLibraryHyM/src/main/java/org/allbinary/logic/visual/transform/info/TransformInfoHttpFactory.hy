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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass TransformInfoHttpFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [#^ HashMap propertiesHashMap #^ PageContext pageContext]
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpContext [TransformInfoHttpContext])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpStore [TransformInfoHttpStore])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (setv weblisketSession (WeblisketSession propertiesHashMap pageContext))
      (if (not (. (StringValidationUtil.getInstance) (isEmpty (weblisketSession.getStoreName))))
        (do
          (setv storeFrontInterface (StoreFrontFactory.getInstance (weblisketSession.getStoreName)))
          (if (is-not storeFrontInterface None)
            (return (TransformInfoHttpStore storeFrontInterface propertiesHashMap pageContext))
            (raise (Exception (+ "No StoreFront with: " (if (is-not (setx _js (weblisketSession.getStoreName)) None) _js "null"))))))
        (return (TransformInfoHttpContext propertiesHashMap pageContext)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION "TransformInfoFactory" commonStrings.GET_INSTANCE e))
        (raise e)))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

