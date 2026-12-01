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
; package org.allbinary.data.tables.advertisement.campaign.internal
(import __future__ [annotations])
(defclass AdvertisementCampaignInternalEntityFactory []
  (setv #^ str CLASSNAME "org.allbinary.data.tables.AdvertisementCampaignEntity")
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntity [AdvertisementCampaignInternalEntity])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (return (AdvertisementCampaignInternalEntity))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION "AdvertisementCampaignEntityFactory" commonStrings.GET_INSTANCE e))
        (return None)))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

