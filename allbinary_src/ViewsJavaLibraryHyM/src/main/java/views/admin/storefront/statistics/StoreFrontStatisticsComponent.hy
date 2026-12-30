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
; package views.admin.storefront.statistics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] StoreFrontStatisticsComponent [HttpStoreComponentView]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "newStoreFrontInterface" None))
    (. (vars self) (setdefault "domNodeInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "newStoreFrontInterface" (vars self))
      (setv self.newStoreFrontInterface None))
    (when (not-in "domNodeInterface" (vars self))
      (setv self.domNodeInterface None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics [RealTimeStoreFrontStatistics])
    (import org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView [RealTimeStoreFrontStatisticsView])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.newStoreFrontInterface (StoreFrontFactory.getInstance (transformInfoInterface.getStoreName)))
    (setv self.domNodeInterface (RealTimeStoreFrontStatisticsView (RealTimeStoreFrontStatistics self.newStoreFrontInterface) (. (self.getWeblisketSession) (getRole))))
    None)
  (defn addDomNodeInterfaces [self]
    (import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
    (self.addDomNodeInterface self.domNodeInterface)
    None)
  (defn view [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.addDomNodeInterfaces)
      (return (java_super_call (super) "view"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None))

; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics import RealTimeStoreFrontStatistics
; from org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView import RealTimeStoreFrontStatisticsView
; from org.allbinary.data.tree.dom.DomNodeInterface import DomNodeInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

