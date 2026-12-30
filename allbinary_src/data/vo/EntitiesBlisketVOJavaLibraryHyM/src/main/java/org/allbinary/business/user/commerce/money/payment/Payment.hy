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
; package org.allbinary.business.user.commerce.money.payment
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.business.user.commerce.money.payment.PaymentInterface [PaymentInterface])
(defclass Payment [#* (java_bases PaymentInterface DomNodeInterface)]
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "expiration" (vars self))
      (setv self.expiration None))
    (when (not-in "encryption" (vars self))
      (setv self.encryption None))
    (when (not-in "number" (vars self))
      (setv self.number None))
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "type_" (vars self))
      (setv self.type_ None))
    (when (not-in "tenderType" (vars self))
      (setv self.tenderType None))
    (when (not-in "transactionType" (vars self))
      (setv self.transactionType None))
    (when (not-in "aba" (vars self))
      (setv self.aba None))
    (when (not-in "account" (vars self))
      (setv self.account None))
    (when (not-in "accountType" (vars self))
      (setv self.accountType None))
    (when (not-in "authorizationCode" (vars self))
      (setv self.authorizationCode None))
    (when (not-in "checkNumber" (vars self))
      (setv self.checkNumber None))
    (when (not-in "checkType" (vars self))
      (setv self.checkType None))
    (when (not-in "driversLicense" (vars self))
      (setv self.driversLicense None))
    (when (not-in "magneticInkCheckReader" (vars self))
      (setv self.magneticInkCheckReader None))
    (setv self.isDefault_field False)
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HashMap")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor1_1 [self #^ HashMap payment]
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.control.crypt.SuperCrypt [SuperCrypt])
    (__class__._init_fields self)
    (setv self.name (payment.get PaymentData.NAME))
    (setv self.type_ (payment.get PaymentData.TYPE))
    (setv self.expiration (payment.get PaymentData.EXPIRATION))
    (setv self.encryption (payment.get (. (EntryData.getInstance) ENCRYPTION)))
    (setv self.number (. (SuperCrypt (int (int self.encryption))) (decrypt (payment.get PaymentData.NUMBER))))
    (setv self.id (payment.get PaymentData.ID))
    (setv def_ (payment.get (. (EntryData.getInstance) DEFAULT)))
    (if (and (is-not def_ None) (= (java_compare_to def_ (. (EntryData.getInstance) DEFAULT)) 0))
      (setv self.isDefault_field True)
      (setv self.isDefault_field False))
    (setv self.tenderType (payment.get PaymentData.TENDERTYPE))
    (setv self.transactionType (payment.get PaymentData.TRANSACTIONTYPE))
    (setv self.aba (payment.get PaymentData.ABA))
    (setv self.account (payment.get PaymentData.ACCOUNT))
    (setv self.accountType (payment.get PaymentData.ACCOUNTTYPE))
    (setv self.authorizationCode (payment.get PaymentData.AUTHORIZATIONCODE))
    (setv self.checkNumber (payment.get PaymentData.CHECKNUMBER))
    (setv self.checkType (payment.get PaymentData.CHECKTYPE))
    (setv self.driversLicense (payment.get PaymentData.DRIVERSLICENSE))
    (setv self.magneticInkCheckReader (payment.get PaymentData.MAGNETICINKCHECKREADER))
    None)
  (defn _constructor1_2 [self #^ ServletRequest request]
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (__class__._init_fields self)
    (setv self.name (request.getParameter PaymentData.NAME))
    (setv self.type_ (request.getParameter PaymentData.TYPE))
    (setv self.expiration (request.getParameter PaymentData.EXPIRATION))
    (setv self.number (request.getParameter PaymentData.NUMBER))
    (setv self.tenderType (request.getParameter PaymentData.TENDERTYPE))
    (setv self.transactionType (request.getParameter PaymentData.TRANSACTIONTYPE))
    (setv self.aba (request.getParameter PaymentData.ABA))
    (setv self.account (request.getParameter PaymentData.ACCOUNT))
    (setv self.accountType (request.getParameter PaymentData.ACCOUNTTYPE))
    (setv self.authorizationCode (request.getParameter PaymentData.AUTHORIZATIONCODE))
    (setv self.checkNumber (request.getParameter PaymentData.CHECKNUMBER))
    (setv self.checkType (request.getParameter PaymentData.CHECKTYPE))
    (setv self.driversLicense (request.getParameter PaymentData.DRIVERSLICENSE))
    (setv self.magneticInkCheckReader (request.getParameter PaymentData.MAGNETICINKCHECKREADER))
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    None)
  (defn isValid [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.business.user.commerce.money.payment.types.CreditCardType [CreditCardType])
    (setv stringUtil (StringUtil.getInstance))
    (setv aFalse False)
    (when (or (is self.name None) (= (java_compare_to self.name stringUtil.EMPTY_STRING) 0))
      (return aFalse))
    (when (or (is self.type_ None) (= (java_compare_to self.type_ stringUtil.EMPTY_STRING) 0))
      (return aFalse))
    (when (or (is self.expiration None) (= (java_compare_to self.expiration stringUtil.EMPTY_STRING) 0))
      (return aFalse))
    (when (or (is self.number None) (= (java_compare_to self.number stringUtil.EMPTY_STRING) 0))
      (return aFalse))
    (when (> (len self.number) CreditCardType.MAXLEN)
      (return aFalse))
    (return True))
  (defn setTenderType [self #^ str value]
    (setv self.tenderType value)
    None)
  (defn setTransactionType [self #^ str value]
    (setv self.transactionType value)
    None)
  (defn setAuthorizationCode [self #^ str value]
    (setv self.authorizationCode value)
    None)
  (defn setCheckType [self #^ str value]
    (setv self.checkType value)
    None)
  (defn setCheckNumber [self #^ str value]
    (setv self.checkNumber value)
    None)
  (defn setDriversLicense [self #^ str value]
    (setv self.driversLicense value)
    None)
  (defn setMagneticInkCheckReader [self #^ str value]
    (setv self.magneticInkCheckReader value)
    None)
  (defn setAba [self #^ str value]
    (setv self.aba value)
    None)
  (defn setAccountType [self #^ str value]
    (setv self.accountType value)
    None)
  (defn setName [self #^ str value]
    (setv self.name value)
    None)
  (defn setType [self #^ str value]
    (setv self.type_ value)
    None)
  (defn setExpiration [self #^ str value]
    (setv self.expiration value)
    None)
  (defn setNumber [self #^ str value]
    (setv self.number value)
    None)
  (defn getId [self]
    (return self.id))
  (defn getName [self]
    (return self.name))
  (defn getType [self]
    (return self.type_))
  (defn getExpiration [self]
    (return self.expiration))
  (defn getEncryption [self]
    (return self.encryption))
  (defn getNumber [self]
    (return self.number))
  (defn getTenderType [self]
    (return self.tenderType))
  (defn getTransactionType [self]
    (return self.transactionType))
  (defn getAba [self]
    (return self.aba))
  (defn getAccount [self]
    (return self.account))
  (defn getAccountType [self]
    (return self.accountType))
  (defn getAuthorizationCode [self]
    (return self.authorizationCode))
  (defn getCheckNumber [self]
    (return self.checkNumber))
  (defn getCheckType [self]
    (return self.checkType))
  (defn getDriversLicense [self]
    (return self.driversLicense))
  (defn getMagneticInkCheckReader [self]
    (return self.magneticInkCheckReader))
  (defn getLastFour [self]
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (if (and (> (len self.number) PaymentData.MIN) (<= (len self.number) PaymentData.MAX))
      (return (java_substring self.number (if (and (<= (setx _jw (- (len self.number) 4)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (return "Invalid #"))
    None)
  (defn isDefault [self]
    (return self.isDefault_field))
  (defn toHashMap [self]
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put PaymentData.NAME self.name)
    (hashMap.put PaymentData.TYPE self.type_)
    (hashMap.put PaymentData.EXPIRATION self.expiration)
    (hashMap.put PaymentData.NUMBER (self.getLastFour))
    (hashMap.put PaymentData.TENDERTYPE self.tenderType)
    (hashMap.put PaymentData.TRANSACTIONTYPE self.transactionType)
    (hashMap.put PaymentData.ABA self.aba)
    (hashMap.put PaymentData.ACCOUNT self.account)
    (hashMap.put PaymentData.ACCOUNTTYPE self.accountType)
    (hashMap.put PaymentData.AUTHORIZATIONCODE self.authorizationCode)
    (hashMap.put PaymentData.CHECKNUMBER self.checkNumber)
    (hashMap.put PaymentData.DRIVERSLICENSE self.driversLicense)
    (hashMap.put PaymentData.MAGNETICINKCHECKREADER self.magneticInkCheckReader)
    (if self.isDefault_field
      (hashMap.put (. (EntryData.getInstance) DEFAULT) (. (EntryData.getInstance) DEFAULT))
      (hashMap.put (. (EntryData.getInstance) DEFAULT) (. (StringUtil.getInstance) EMPTY_STRING)))
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hashMap (self.toHashMap))
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document PaymentData.PAYMENT hashMap))
    (return node))
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn view [self]
    (return None))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo [self]
    (return None)))

; from java.util.HashMap import HashMap
; from javax.servlet.ServletRequest import ServletRequest
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.control.crypt.SuperCrypt import SuperCrypt
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.business.user.commerce.money.payment.types.CreditCardType import CreditCardType

