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
; package org.allbinary.business.context.modules.storefront
(import __future__ [annotations])
(defclass StoreFrontFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [storeName]
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity [StoreFrontsEntity])
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory [StoreFrontsEntityFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (setv storeFronts (. (StoreFrontsEntityFactory.getInstance) (getStoreFrontsEntityInstance)))
      (return (storeFronts.getStoreFrontInterface storeName))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) FACTORYERROR))
          (logUtil.put commonStrings.EXCEPTION "StoreFrontFactory" commonStrings.GET_INSTANCE e))
        (return None)))
    None))

; from org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity import StoreFrontsEntity
; from org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory import StoreFrontsEntityFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

