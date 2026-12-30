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
; package org.allbinary.data.tables.user.commerce.inventory.item.permissions
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PermissionItemsEntityFactory []
  (setv #^ PermissionItemsEntityFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return PermissionItemsEntityFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getPermissionItemsEntityInstance []
    (import org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntity [PermissionItemsEntity])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (return (PermissionItemsEntity))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (logUtil.put commonStrings.EXCEPTION "PermissionItemsEntityFactory" commonStrings.GET_INSTANCE e))
        (return None)))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _PermissionItemsEntityFactory_instance []
  (return (PermissionItemsEntityFactory)))

(lazy_static PermissionItemsEntityFactory "instance" _PermissionItemsEntityFactory_instance)

