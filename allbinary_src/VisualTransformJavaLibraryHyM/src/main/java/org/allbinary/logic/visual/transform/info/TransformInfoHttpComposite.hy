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
(defclass TransformInfoHttpComposite []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self self.commonStrings.CONSTRUCTOR))
    (setv self.transformInfoInterface transformInfoInterface)
    None)
  (defn getTransformInfoInterface [self]
    (return self.transformInfoInterface))
  (defn getWeblisketSession [self]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (return (WeblisketSession (self.getPropertiesHashMap) (self.getPageContext))))
  (defn getPageContext [self]
    (return (self.transformInfoInterface.getPageContext)))
  (defn getPropertiesHashMap [self]
    (import java.util.HashMap [HashMap])
    (return (self.transformInfoInterface.getPropertiesHashMap))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

