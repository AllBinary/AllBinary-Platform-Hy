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
; package org.allbinary.business.installer
;Warning you must have sql root access
(import __future__ [annotations])
(defclass InitDb []
  (defn _init_fields [self]
    (when (not-in "anyType" (vars self))
      (setv self.anyType None))
    (setv self.METHOD_CALL_GET_HOST_NAME "getHostName")
    (setv self.METHOD_CALL_ADD_USERS "addUsers")
    (setv self.METHOD_CALL_ADD_DATABASES "addDatabases")
    (setv self.METHOD_CALL_ADD_TABLES "addTables")
    (setv self.METHOD_CALL_TEMP_MAIN_PATH "useTemporaryMainPath")
    (setv self.METHOD_CALL_MAIN_PATH "useNormalMainPath")
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (__class__._init_fields self)
    None)
  (defn _constructor1 [self dbConnectionInfo]
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (__class__._init_fields self)
    None)
  (defn setHelper [self anyType]
    (setv self.anyType anyType)
    None)
  (defn getHelper [self]
    (return self.anyType))
  (defn getHostName [self]
    (try
      (setv dynamicClass (type self.anyType))
      (setv method (dynamicClass.getMethod self.METHOD_CALL_GET_HOST_NAME None))
      (setv result (method.invoke self.anyType None))
      (return result)
      (except [e Exception]
        (return None)))
    None)
  (defn addUsers [self]
    (try
      (setv dynamicClass (type self.anyType))
      (setv method (dynamicClass.getMethod self.METHOD_CALL_ADD_USERS None))
      (setv result (method.invoke self.anyType None))
      (return result)
      (except [e Exception]
        (return False)))
    None)
  (defn addDatabases [self]
    (try
      (setv dynamicClass (type self.anyType))
      (setv method (dynamicClass.getMethod self.METHOD_CALL_ADD_DATABASES None))
      (setv result (method.invoke self.anyType None))
      (return result)
      (except [e Exception]
        (return False)))
    None)
  (defn addTables [self]
    (try
      (setv dynamicClass (type self.anyType))
      (setv method (dynamicClass.getMethod self.METHOD_CALL_ADD_TABLES None))
      (setv result (method.invoke self.anyType None))
      (return result)
      (except [e Exception]
        (return False)))
    None)
  (defn useTemporaryMainPath [self]
    (try
      (setv dynamicClass (type self.anyType))
      (setv method (dynamicClass.getMethod self.METHOD_CALL_TEMP_MAIN_PATH None))
      (setv result (method.invoke self.anyType None))
      (return result)
      (except [e Exception]
        (return False)))
    None)
  (defn useNormalMainPath [self]
    (try
      (setv dynamicClass (type self.anyType))
      (setv method (dynamicClass.getMethod self.METHOD_CALL_MAIN_PATH None))
      (setv result (method.invoke self.anyType None))
      (return result)
      (except [e Exception]
        (return False)))
    None))

; from java.lang.reflect.Method import Method
; from org.allbinary.business.init.db.DbConnectionInfo import DbConnectionInfo
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException

