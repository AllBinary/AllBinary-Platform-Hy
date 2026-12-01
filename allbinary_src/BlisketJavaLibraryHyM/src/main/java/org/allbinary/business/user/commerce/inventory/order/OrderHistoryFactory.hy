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
; package org.allbinary.business.user.commerce.inventory.order
;Retrieves a single order for a user
(import __future__ [annotations])
(defclass OrderHistoryFactory []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance [id]
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity [OrderHistoryEntity])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (setv orderHistoryEntityInterface (OrderHistoryEntity))
      (return (orderHistoryEntityInterface.getOrder id))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) FACTORYERROR))
          (logUtil.put commonStrings.EXCEPTION "OrderHistoryFactory" commonStrings.GET_INSTANCE e))
        (return None)))
    None))

; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity import OrderHistoryEntity
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

