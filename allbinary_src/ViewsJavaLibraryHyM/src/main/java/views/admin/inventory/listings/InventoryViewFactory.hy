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
; package views.admin.inventory.listings
(import __future__ [annotations])
(defclass InventoryViewFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [searchRequest]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import views.generic.inventory.InventorySearch [InventorySearch])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (return (InventorySearch searchRequest))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION "InventoryViewFactory" "getInstance(SearchRequest)" e))
        (return None)))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.string.CommonStrings import CommonStrings
; from views.generic.inventory.InventorySearch import InventorySearch
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

