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
; package org.allbinary.business.user
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(import org.allbinary.logic.control.validate.ValidationInterface [ValidationInterface])
; Java interface
(defclass [java_inherited_overloads] UserInterface [#* (java_bases TableMappingInterface ValidationInterface)]
  (defn setUserName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setPrefixName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setFirstName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setLastName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setMiddleName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setSuffixName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setCompany [self #^ str value]
    (raise (NotImplementedError)))
  (defn setPositionAtCompany [self #^ str value]
    (raise (NotImplementedError)))
  (defn setMainEmail [self #^ str value]
    (raise (NotImplementedError)))
  (defn setSecondaryEmail [self #^ str value]
    (raise (NotImplementedError)))
  (defn setHomePhone [self #^ str value]
    (raise (NotImplementedError)))
  (defn setCellPhone [self #^ str value]
    (raise (NotImplementedError)))
  (defn setWorkPhone [self #^ str value]
    (raise (NotImplementedError)))
  (defn setOtherContact [self #^ str value]
    (raise (NotImplementedError)))
  (defn setElectronicContact [self #^ str value]
    (raise (NotImplementedError)))
  (defn setFax [self #^ str value]
    (raise (NotImplementedError)))
  (defn setRole [self #^ UserRole aRole]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (raise (NotImplementedError)))
  (defn setEncryption [self #^ str value]
    (raise (NotImplementedError)))
  (defn setSecret [self #^ str value]
    (raise (NotImplementedError)))
  (defn setPassword [self #^ str value]
    (raise (NotImplementedError)))
  (defn setPermissions [self #^ str value]
    (raise (NotImplementedError)))
  (defn enable [self]
    (raise (NotImplementedError)))
  (defn setEnable [self #^ str enable]
    (raise (NotImplementedError)))
  (defn getUserName [self]
    (raise (NotImplementedError)))
  (defn getPrefixName [self]
    (raise (NotImplementedError)))
  (defn getFirstName [self]
    (raise (NotImplementedError)))
  (defn getLastName [self]
    (raise (NotImplementedError)))
  (defn getMiddleName [self]
    (raise (NotImplementedError)))
  (defn getSuffixName [self]
    (raise (NotImplementedError)))
  (defn getCompany [self]
    (raise (NotImplementedError)))
  (defn getPositionAtCompany [self]
    (raise (NotImplementedError)))
  (defn getMainEmail [self]
    (raise (NotImplementedError)))
  (defn getSecondaryEmail [self]
    (raise (NotImplementedError)))
  (defn getHomePhone [self]
    (raise (NotImplementedError)))
  (defn getCellPhone [self]
    (raise (NotImplementedError)))
  (defn getWorkPhone [self]
    (raise (NotImplementedError)))
  (defn getOtherContact [self]
    (raise (NotImplementedError)))
  (defn getElectronicContact [self]
    (raise (NotImplementedError)))
  (defn getFax [self]
    (raise (NotImplementedError)))
  (defn getRole [self]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (raise (NotImplementedError)))
  (defn getEncryption [self]
    (raise (NotImplementedError)))
  (defn getSecret [self]
    (raise (NotImplementedError)))
  (defn getPassword [self]
    (raise (NotImplementedError)))
  (defn getPermissions [self]
    (raise (NotImplementedError)))
  (defn getUserConfigurationInterface [self]
    (import org.allbinary.business.user.modules.configuration.UserConfigurationInterface [UserConfigurationInterface])
    (raise (NotImplementedError)))
  (defn setUserConfigurationInterface [self #^ UserConfigurationInterface userConfigurationInterface]
    (import org.allbinary.business.user.modules.configuration.UserConfigurationInterface [UserConfigurationInterface])
    (raise (NotImplementedError)))
  (defn toPasswordHashMap [self]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError)))
  (defn validateSession [self #^ WeblisketSessionInterface weblisketSession]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (raise (NotImplementedError)))
  (defn updateSession [self #^ WeblisketSessionInterface weblisketSession]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (raise (NotImplementedError)))
  (defn isSessionValid [self]
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.user.modules.configuration.UserConfigurationInterface import UserConfigurationInterface
; from org.allbinary.business.user.role.UserRole import UserRole
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface import WeblisketSessionInterface

