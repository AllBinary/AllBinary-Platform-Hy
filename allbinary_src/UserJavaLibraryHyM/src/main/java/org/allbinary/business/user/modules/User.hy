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
; package org.allbinary.business.user.modules
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import datetime)
(import java.util.Calendar [Calendar])
(import org.allbinary.business.user.UserInterface [UserInterface])
(defclass User [UserInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    (when (not-in "prefixName" (vars self))
      (setv self.prefixName None))
    (when (not-in "firstName" (vars self))
      (setv self.firstName None))
    (when (not-in "lastName" (vars self))
      (setv self.lastName None))
    (when (not-in "middleName" (vars self))
      (setv self.middleName None))
    (when (not-in "suffixName" (vars self))
      (setv self.suffixName None))
    (when (not-in "company" (vars self))
      (setv self.company None))
    (when (not-in "positionAtCompany" (vars self))
      (setv self.positionAtCompany None))
    (when (not-in "mainEmail" (vars self))
      (setv self.mainEmail None))
    (when (not-in "secondaryEmail" (vars self))
      (setv self.secondaryEmail None))
    (when (not-in "homePhone" (vars self))
      (setv self.homePhone None))
    (when (not-in "cellPhone" (vars self))
      (setv self.cellPhone None))
    (when (not-in "workPhone" (vars self))
      (setv self.workPhone None))
    (when (not-in "otherContact" (vars self))
      (setv self.otherContact None))
    (when (not-in "electronicDevice" (vars self))
      (setv self.electronicDevice None))
    (when (not-in "fax" (vars self))
      (setv self.fax None))
    (when (not-in "role" (vars self))
      (setv self.role None))
    (when (not-in "encryption" (vars self))
      (setv self.encryption None))
    (when (not-in "secret" (vars self))
      (setv self.secret None))
    (when (not-in "password" (vars self))
      (setv self.password None))
    (when (not-in "enable_field" (vars self))
      (setv self.enable_field None))
    (when (not-in "permissions" (vars self))
      (setv self.permissions None))
    (when (not-in "userConfigurationInterface" (vars self))
      (setv self.userConfigurationInterface None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HttpServletRequest")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory [UserConfigurationInterfaceFactory])
    (import org.allbinary.business.user.password.Password [Password])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (setv self.userConfigurationInterface (UserConfigurationInterfaceFactory.getInstance))
    (setv self.password (Password (. (StringUtil.getInstance) EMPTY_STRING)))
    None)
  (defn _constructor1_1 [self #^ HttpServletRequest request]
    (import org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory [UserConfigurationInterfaceFactory])
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (__class__._init_fields self)
    (self.getFormData (. (RequestParams request) (toHashMap)))
    (setv self.userConfigurationInterface ((getattr UserConfigurationInterfaceFactory "getInstance_j1_2" UserConfigurationInterfaceFactory.getInstance) (self.getRole)))
    None)
  (defn _constructor1_2 [self #^ HashMap userHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory [UserConfigurationInterfaceFactory])
    (__class__._init_fields self)
    (self.getFormData userHashMap)
    (setv self.userConfigurationInterface ((getattr UserConfigurationInterfaceFactory "getInstance_j1_2" UserConfigurationInterfaceFactory.getInstance) (self.getRole)))
    None)
  (defn getFormData [self #^ HashMap userHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.password.Password [Password])
    (import org.allbinary.business.user.role.UserRoleB [UserRoleB])
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (import org.allbinary.business.user.username.UserName [UserName])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionData [WeblisketSessionData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv self.userName (. (UserName userHashMap) (get)))
    (setv stringUtil (StringUtil.getInstance))
    (setv passwordString (stringUtil.getNonNull (userHashMap.get UserData.PASSWORD)))
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (and (stringValidationUtil.isEmpty self.userName) (stringValidationUtil.isEmpty passwordString))
      (setv self.userName (stringUtil.getNonNull (userHashMap.get WeblisketSessionData.REMOVABLEUSERNAME)))
      (setv passwordString (stringUtil.getNonNull (userHashMap.get WeblisketSessionData.REMOVABLEPASSWORD))))
    (setv encryption (stringUtil.getNonNull (userHashMap.get (. (EntryData.getInstance) ENCRYPTION))))
    (setv secret (stringUtil.getNonNull (userHashMap.get UserData.SECRET)))
    (setv self.password (Password passwordString))
    (setv self.prefixName (stringUtil.getNonNull (userHashMap.get UserData.PREFIXNAME)))
    (setv self.firstName (stringUtil.getNonNull (userHashMap.get UserData.FIRSTNAME)))
    (setv self.lastName (stringUtil.getNonNull (userHashMap.get UserData.LASTNAME)))
    (setv self.middleName (stringUtil.getNonNull (userHashMap.get UserData.MIDDLENAME)))
    (setv self.suffixName (stringUtil.getNonNull (userHashMap.get UserData.SUFFIXNAME)))
    (setv self.company (stringUtil.getNonNull (userHashMap.get UserData.COMPANY)))
    (setv self.positionAtCompany (stringUtil.getNonNull (userHashMap.get UserData.POSITIONATCOMPANY)))
    (setv self.mainEmail (stringUtil.getNonNull (userHashMap.get UserData.MAINEMAIL)))
    (setv self.secondaryEmail (stringUtil.getNonNull (userHashMap.get UserData.SECONDARYEMAIL)))
    (setv self.homePhone (stringUtil.getNonNull (userHashMap.get UserData.HOMEPHONE)))
    (setv self.cellPhone (stringUtil.getNonNull (userHashMap.get UserData.CELLPHONE)))
    (setv self.workPhone (stringUtil.getNonNull (userHashMap.get UserData.WORKPHONE)))
    (setv self.otherContact (stringUtil.getNonNull (userHashMap.get UserData.OTHERCONTACT)))
    (setv self.electronicDevice (stringUtil.getNonNull (userHashMap.get UserData.ELECTRONICDEVICE)))
    (setv self.fax (stringUtil.getNonNull (userHashMap.get UserData.FAX)))
    (setv self.role (UserRoleB.getRole (userHashMap.get UserRoleData.NAME)))
    (setv self.permissions (stringUtil.getNonNull (userHashMap.get UserData.PERMISSIONS)))
    (cond
      (and (not (stringValidationUtil.isEmpty self.permissions)) (= (java_compare_to self.permissions (. (StoreFrontData.getInstance) NAME)) 0))
        (setv self.permissions (stringUtil.getNonNull (userHashMap.get (. (StoreFrontData.getInstance) NAME))))
      (is self.permissions None)
        (setv self.permissions "No Permissions"))
    (setv self.enable_field (stringUtil.getNonNull (userHashMap.get (. (EntryData.getInstance) ENABLE))))
    None)
  (defn isValid [self]
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.username.UserName [UserName])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv valid True)
      (when (not (. (UserName.getInstance) (isValid self.userName)))
        (setv valid False))
      (when (not (java_predicate self.password "isValid"))
        (setv valid False))
      (setv stringValidationUtil (StringValidationUtil.getInstance))
      (when (not (stringValidationUtil.isValidRequired self.firstName 1 UserData.MAXLEN))
        (setv valid False))
      (when (not (stringValidationUtil.isValidRequired self.lastName 1 UserData.MAXLEN))
        (setv valid False))
      (when (or (not (stringValidationUtil.isValidRequired self.mainEmail 1 UserData.MAXLEN)) (= (self.mainEmail.find "@") (- 1)))
        (setv valid False))
      (return valid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VALIDATIONERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put "Failed to validate form" self commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.username.UserName [UserName])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringValidationUtil (StringValidationUtil.getInstance))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (UserName.getValidationInfo self.userName))
      (stringBuffer.append (self.password.getValidationInfo))
      (when (not (stringValidationUtil.isValidRequired self.firstName 1 UserData.MAXLEN))
        (stringBuffer.append "Please enter a valid First Name.<br />"))
      (when (not (stringValidationUtil.isValidRequired self.lastName 1 UserData.MAXLEN))
        (stringBuffer.append "Please enter a valid Last Name.<br />"))
      (when (or (not (stringValidationUtil.isValidRequired self.mainEmail 1 UserData.MAXLEN)) (= (self.mainEmail.find "@") (- 1)))
        (stringBuffer.append "Please enter a valid email address.<br />"))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Validating Form")))
    None)
  (defn setUserName [self #^ str value]
    (setv self.userName value)
    None)
  (defn setPrefixName [self #^ str value]
    (setv self.prefixName value)
    None)
  (defn setFirstName [self #^ str value]
    (setv self.firstName value)
    None)
  (defn setLastName [self #^ str value]
    (setv self.lastName value)
    None)
  (defn setMiddleName [self #^ str value]
    (setv self.middleName value)
    None)
  (defn setSuffixName [self #^ str value]
    (setv self.suffixName value)
    None)
  (defn setCompany [self #^ str value]
    (setv self.company value)
    None)
  (defn setPositionAtCompany [self #^ str value]
    (setv self.positionAtCompany value)
    None)
  (defn setMainEmail [self #^ str value]
    (setv self.mainEmail value)
    None)
  (defn setSecondaryEmail [self #^ str value]
    (setv self.secondaryEmail value)
    None)
  (defn setHomePhone [self #^ str value]
    (setv self.homePhone value)
    None)
  (defn setCellPhone [self #^ str value]
    (setv self.cellPhone value)
    None)
  (defn setWorkPhone [self #^ str value]
    (setv self.workPhone value)
    None)
  (defn setOtherContact [self #^ str value]
    (setv self.otherContact value)
    None)
  (defn setElectronicContact [self #^ str value]
    (setv self.electronicDevice value)
    None)
  (defn setFax [self #^ str value]
    (setv self.fax value)
    None)
  (defn setRole [self #^ UserRole role]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (setv self.role role)
    None)
  (defn setPermissions [self #^ str value]
    (setv self.permissions value)
    None)
  (defn setEncryption [self #^ str value]
    (setv self.encryption value)
    None)
  (defn setSecret [self #^ str value]
    (setv self.secret value)
    None)
  (defn setPassword [self #^ str value]
    (self.password.set value)
    None)
  (defn enable [self]
    (self.setEnable "Yes")
    None)
  (defn disable [self]
    (self.setEnable "No")
    None)
  (defn setEnable [self #^ str enable]
    (setv self.enable_field enable)
    None)
  (defn getUserName [self]
    (return self.userName))
  (defn getPrefixName [self]
    (return self.prefixName))
  (defn getFirstName [self]
    (return self.firstName))
  (defn getLastName [self]
    (return self.lastName))
  (defn getMiddleName [self]
    (return self.middleName))
  (defn getSuffixName [self]
    (return self.suffixName))
  (defn getCompany [self]
    (return self.company))
  (defn getPositionAtCompany [self]
    (return self.positionAtCompany))
  (defn getMainEmail [self]
    (return self.mainEmail))
  (defn getSecondaryEmail [self]
    (return self.secondaryEmail))
  (defn getHomePhone [self]
    (return self.homePhone))
  (defn getCellPhone [self]
    (return self.cellPhone))
  (defn getWorkPhone [self]
    (return self.workPhone))
  (defn getOtherContact [self]
    (return self.otherContact))
  (defn getElectronicContact [self]
    (return self.electronicDevice))
  (defn getFax [self]
    (return self.fax))
  (defn getRole [self]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (return self.role))
  (defn getPermissions [self]
    (return self.permissions))
  (defn getEncryption [self]
    (return self.encryption))
  (defn getSecret [self]
    (return self.secret))
  (defn getPassword [self]
    (return (self.password.get)))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.modules.configuration.UserConfigurationDomDocumentMapping [UserConfigurationDomDocumentMapping])
    (setv values (BasicArrayListD))
    (values.add self.userName)
    (values.add self.prefixName)
    (values.add self.firstName)
    (values.add self.lastName)
    (values.add self.middleName)
    (values.add self.suffixName)
    (values.add self.company)
    (values.add self.positionAtCompany)
    (values.add self.mainEmail)
    (values.add self.secondaryEmail)
    (values.add self.homePhone)
    (values.add self.cellPhone)
    (values.add self.workPhone)
    (values.add self.otherContact)
    (values.add self.electronicDevice)
    (values.add self.fax)
    (values.add (str (self.getRole)))
    (setv userConfigurationDomDocumentMapping (UserConfigurationDomDocumentMapping (self.getUserConfigurationInterface)))
    (values.add (userConfigurationDomDocumentMapping.toDomDocumentString))
    (values.add self.permissions)
    (values.addAllList (self.password.toVector self.secret))
    (values.add self.enable_field)
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (values.add time)
    (values.add time)
    (return values))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.modules.configuration.UserConfigurationDomDocumentMapping [UserConfigurationDomDocumentMapping])
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv values (. (StdUtil.getInstance) (createHashMap)))
    (values.put UserData.USERNAME self.userName)
    (values.put UserData.PREFIXNAME self.prefixName)
    (values.put UserData.FIRSTNAME self.firstName)
    (values.put UserData.LASTNAME self.lastName)
    (values.put UserData.MIDDLENAME self.middleName)
    (values.put UserData.SUFFIXNAME self.suffixName)
    (values.put UserData.COMPANY self.company)
    (values.put UserData.POSITIONATCOMPANY self.positionAtCompany)
    (values.put UserData.MAINEMAIL self.mainEmail)
    (values.put UserData.SECONDARYEMAIL self.secondaryEmail)
    (values.put UserData.HOMEPHONE self.homePhone)
    (values.put UserData.CELLPHONE self.cellPhone)
    (values.put UserData.WORKPHONE self.workPhone)
    (values.put UserData.OTHERCONTACT self.otherContact)
    (values.put UserData.ELECTRONICDEVICE self.electronicDevice)
    (values.put UserData.FAX self.fax)
    (when (is-not (self.getRole) None)
      (values.put UserRoleData.NAME (str (self.getRole))))
    (setv userConfigurationDomDocumentMapping (UserConfigurationDomDocumentMapping (self.getUserConfigurationInterface)))
    (values.put UserData.CONFIGURATION (userConfigurationDomDocumentMapping.toDomDocumentString))
    (values.put UserData.PERMISSIONS self.permissions)
    (values.putAll (self.password.toHashMap self.secret))
    (values.put (. (EntryData.getInstance) ENABLE) self.enable_field)
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (values.put (. (EntryData.getInstance) LASTMODIFIED) time)
    (return values))
  (defn toPasswordHashMap [self]
    (import java.util.HashMap [HashMap])
    (return (self.password.toHashMap self.secret)))
  (defn validateSession [self #^ WeblisketSessionInterface weblisketSession]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (weblisketSession.setAuthenticated)
    (weblisketSession.setRole (self.getRole))
    (weblisketSession.setUserName (self.getUserName))
    None)
  (defn updateSession [self #^ WeblisketSessionInterface weblisketSession]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    None)
  (defn isSessionValid [self]
    (return True))
  (defn getKey [self]
    (return self.userName))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn getUserConfigurationInterface [self]
    (import org.allbinary.business.user.modules.configuration.UserConfigurationInterface [UserConfigurationInterface])
    (return self.userConfigurationInterface))
  (defn setUserConfigurationInterface [self #^ UserConfigurationInterface userConfigurationInterface]
    (import org.allbinary.business.user.modules.configuration.UserConfigurationInterface [UserConfigurationInterface])
    (setv self.userConfigurationInterface userConfigurationInterface)
    None))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.modules.configuration.UserConfigurationDomDocumentMapping import UserConfigurationDomDocumentMapping
; from org.allbinary.business.user.modules.configuration.UserConfigurationInterface import UserConfigurationInterface
; from org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory import UserConfigurationInterfaceFactory
; from org.allbinary.business.user.password.Password import Password
; from org.allbinary.business.user.role.UserRole import UserRole
; from org.allbinary.business.user.role.UserRoleB import UserRoleB
; from org.allbinary.business.user.role.UserRoleData import UserRoleData
; from org.allbinary.business.user.username.UserName import UserName
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionData import WeblisketSessionData
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface import WeblisketSessionInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

