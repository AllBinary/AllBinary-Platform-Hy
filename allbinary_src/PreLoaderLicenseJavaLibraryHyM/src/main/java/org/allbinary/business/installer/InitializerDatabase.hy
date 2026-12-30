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
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass InitializerDatabase []
  (setv #^ int MAXDB 30)
  (setv #^ int MAX 16)
  (setv #^ int MIN 4)
  (setv #^ int MINPASSWORD 0)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "adminDbUserName" (vars self))
      (setv self.adminDbUserName None))
    (when (not-in "adminDbPassword" (vars self))
      (setv self.adminDbPassword None))
    (when (not-in "adminJdbcDriver" (vars self))
      (setv self.adminJdbcDriver None))
    (when (not-in "adminSchema" (vars self))
      (setv self.adminSchema None))
    (when (not-in "adminServer" (vars self))
      (setv self.adminServer None))
    (when (not-in "adminPort" (vars self))
      (setv self.adminPort None))
    (when (not-in "initDb" (vars self))
      (setv self.initDb None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 2)
      (__class__.__jconstructor2 self #* args))
    None)
  (defn __jconstructor2 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbeClientInformationInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "Map")))))
      (__class__._constructor2_1 self #* args)
      (__class__._constructor2_2 self #* args))
    None)
  (defn _constructor2_1 [self #^ AbeClientInformationInterface abeClientInformation #^ Map map]
    (import java.util.HashMap [HashMap])
    (import java.util.Map [Map])
    (import java.util.Set [Set])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (__class__._init_fields self)
    (setv stringBuffer (StringMaker))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv keys (map.keySet))
    (setv keyArray (keys.toArray))
    (setv size (len keyArray))
    (for [index (range 0 size)]
      (setv key (get keyArray index))
      (setv values (map.get key))
      (hashMap.put (java_new_string key) (java_new_string (get values 0)))
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append "key: ")
      (stringBuffer.append key)
      (stringBuffer.append " Value: ")
      (stringBuffer.append (get values 0))
      (self.logUtil.putF (str stringBuffer) self "getFormData()"))
    (self.getFormData abeClientInformation hashMap)
    None)
  (defn _constructor2_2 [self #^ AbeClientInformationInterface abeClientInformation #^ HashMap initHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (__class__._init_fields self)
    (self.getFormData abeClientInformation initHashMap)
    None)
  (defn getFormData [self #^ AbeClientInformationInterface abeClientInformation #^ HashMap hashMap]
    (import org.allbinary.business.installer.InitializerData [InitializerData])
    (import org.allbinary.business.installer.DynamicInitDb [DynamicInitDb])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.init.db.DatabaseConnectionInfoInterface [DatabaseConnectionInfoInterface])
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (try
      (setv initializerData (InitializerData.getInstance))
      (self.setAdminDbUserName (hashMap.get initializerData.DBUSER))
      (self.setAdminDbPassword (hashMap.get initializerData.DBPASSWORD))
      (self.setAdminJdbcDriver (hashMap.get initializerData.ADMINJDBCDRIVER))
      (self.setAdminSchema (hashMap.get initializerData.ADMINSCHEMA))
      (self.setAdminServer (hashMap.get initializerData.ADMINSERVER))
      (self.setAdminPort (hashMap.get initializerData.ADMINPORT))
      (setv dbConnectionInfo (DbConnectionInfo))
      (setv adminDbName (. (StringUtil.getInstance) EMPTY_STRING))
      (dbConnectionInfo.setJdbcDriver (self.getAdminJdbcDriver))
      (dbConnectionInfo.setName adminDbName)
      (dbConnectionInfo.setUserName (self.getAdminDbUserName))
      (dbConnectionInfo.setPassword (self.getAdminDbPassword))
      (dbConnectionInfo.setSchema (self.getAdminSchema))
      (dbConnectionInfo.setServer (self.getAdminServer))
      (dbConnectionInfo.setPort (self.getAdminPort))
      (setv self.initDb (DynamicInitDb abeClientInformation dbConnectionInfo))
      (except [e Exception]
        (self.logUtil.put "Unable to get form data" self "getFormData()" e)))
    None)
  (defn isJdbcDriverValid [self #^ str jdbcDriverClassPathString]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (. ((fn [jname] (getattr (__import__ jname :fromlist ["*"]) (get (jname.rsplit "." 1) (- 1)))) jdbcDriverClassPathString) (newInstance))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn isValid [self]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv isValid True)
    (when (not (self.isJdbcDriverValid self.adminJdbcDriver))
      (setv isValid False))
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (not (stringValidationUtil.isValidRequired self.adminDbUserName InitializerDatabase.MIN InitializerDatabase.MAX))
      (setv isValid False))
    (when (not (stringValidationUtil.isValidNotRequired self.adminDbPassword InitializerDatabase.MINPASSWORD InitializerDatabase.MAX))
      (setv isValid False))
    (return isValid))
  (defn getJdbcDriverValidationInfo [self #^ str jdbcDriver]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "The JDBC driver (")
    (stringBuffer.append jdbcDriver)
    (stringBuffer.append ") you have provided is not valid.<br/>")
    (return (str stringBuffer)))
  (defn getInvalidInfo [self]
    (import org.allbinary.business.installer.InitializerData [InitializerData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv isValid True)
    (setv isJdbcDriversValid True)
    (setv stringBuffer (StringMaker))
    (when (not (self.isJdbcDriverValid self.adminJdbcDriver))
      (setv isJdbcDriversValid False)
      (stringBuffer.append (self.getJdbcDriverValidationInfo (self.getAdminJdbcDriver))))
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (not (stringValidationUtil.isValidRequired self.adminDbUserName InitializerDatabase.MIN InitializerDatabase.MAX))
      (stringBuffer.append (+ "Admin username should be < " (str InitializerDatabase.MAX) " and > " (str InitializerDatabase.MIN) " characters in length.<br />")))
    (when (not (stringValidationUtil.isValidNotRequired self.adminDbPassword InitializerDatabase.MINPASSWORD InitializerDatabase.MAX))
      (stringBuffer.append (+ "Admin password should be < " (str InitializerDatabase.MAX) " and > " (str InitializerDatabase.MINPASSWORD) " characters in length.<br />")))
    (when (not isJdbcDriversValid)
      (stringBuffer.append (. (InitializerData.getInstance) (getJdbcDriverSolutionInfo))))
    (return (str stringBuffer)))
  (defn createUsers [self]
    (try
      (self.initDb.addUsers)
      (return True)
      (except [e Exception]
        (self.logUtil.put "Unable to Create Users" self "createUsers()" e)
        (return False)))
    None)
  (defn createDatabases [self]
    (try
      (self.initDb.addDatabases)
      (return True)
      (except [e Exception]
        (self.logUtil.put "Unable to Create Databases" self "createDatabases()" e)
        (return False)))
    None)
  (defn createTables [self]
    (try
      (self.initDb.addTables)
      (return True)
      (except [e Exception]
        (self.logUtil.put "Unable to Create Tables" self "createTables()" e)
        (return False)))
    None)
  (defn getAdminDbUserName [self]
    (return self.adminDbUserName))
  (defn setAdminDbUserName [self #^ str adminDbUserName]
    (setv self.adminDbUserName adminDbUserName)
    None)
  (defn getAdminDbPassword [self]
    (return self.adminDbPassword))
  (defn setAdminDbPassword [self #^ str adminDbPassword]
    (setv self.adminDbPassword adminDbPassword)
    None)
  (defn getAdminJdbcDriver [self]
    (return self.adminJdbcDriver))
  (defn setAdminJdbcDriver [self #^ str adminJdbcDriver]
    (setv self.adminJdbcDriver adminJdbcDriver)
    None)
  (defn getAdminSchema [self]
    (return self.adminSchema))
  (defn setAdminSchema [self #^ str adminSchema]
    (setv self.adminSchema adminSchema)
    None)
  (defn getAdminServer [self]
    (return self.adminServer))
  (defn setAdminServer [self #^ str adminServer]
    (setv self.adminServer adminServer)
    None)
  (defn getAdminPort [self]
    (return self.adminPort))
  (defn setAdminPort [self #^ str adminPort]
    (setv self.adminPort adminPort)
    None))

; from java.util.HashMap import HashMap
; from java.util.Map import Map
; from java.util.Set import Set
; from org.allbinary.business.init.db.DatabaseConnectionInfoInterface import DatabaseConnectionInfoInterface
; from org.allbinary.business.init.db.DbConnectionInfo import DbConnectionInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

