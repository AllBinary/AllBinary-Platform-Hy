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
; package org.allbinary.business.context.modules.storefronts
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.business.init.InitSql [InitSql])
(defclass [java_inherited_overloads] BasicStoreFrontsEntity [InitSql]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName "storefronts")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (self.setTable self.tableName)
    None)
  (defn getStoreFrontInterface [self #^ str name]
    (import org.allbinary.business.context.modules.storefronts.BasicStoreFront [BasicStoreFront])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (keysAndValues.put (. (StoreFrontData.getInstance) NAME) name)
    (setv storeHashMap (java_super_call (super) "getRow" keysAndValues))
    (when (is storeHashMap None)
      (raise (Exception (+ "No Such Store: " (if (is-not name None) name "null")))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) FACTORYERROR))
      (self.logUtil.putF (+ "StoreFront: " (if (is-not (setx _js (str storeHashMap)) None) _js "null")) self "getStore()"))
    (return (BasicStoreFront storeHashMap))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

