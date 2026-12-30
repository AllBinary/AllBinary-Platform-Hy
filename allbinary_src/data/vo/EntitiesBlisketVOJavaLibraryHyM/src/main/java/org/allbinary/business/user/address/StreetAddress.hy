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
; package org.allbinary.business.user.address
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass StreetAddress []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "street" (vars self))
      (setv self.street None))
    (when (not-in "city" (vars self))
      (setv self.city None))
    (when (not-in "state" (vars self))
      (setv self.state None))
    (when (not-in "code" (vars self))
      (setv self.code None))
    (when (not-in "country" (vars self))
      (setv self.country None))
    (setv self.isDefault_field False)
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args)
      (= (len args) 6)
        (__class__._constructor6 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (cond
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Node")))))
        (__class__._constructor1_1 self #* args)
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "StreetAddress")))))
        (__class__._constructor1_2 self #* args)
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HttpServletRequest")))))
        (__class__._constructor1_3 self #* args)
      True
        (__class__._constructor1_4 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    None)
  (defn _constructor1_1 [self #^ Node node]
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv nameNode (DomSearchHelper.getNode StreetAddressData.NAME (node.getChildNodes)))
    (setv self.name (DomNodeHelper.getTextNodeValue nameNode))
    (setv streetNode (DomSearchHelper.getNode StreetAddressData.STREET (node.getChildNodes)))
    (setv self.street (DomNodeHelper.getTextNodeValue streetNode))
    (setv cityNode (DomSearchHelper.getNode StreetAddressData.CITY (node.getChildNodes)))
    (setv self.city (DomNodeHelper.getTextNodeValue cityNode))
    (setv stateNode (DomSearchHelper.getNode StreetAddressData.STATE (node.getChildNodes)))
    (setv self.state (DomNodeHelper.getTextNodeValue stateNode))
    (setv codeNode (DomSearchHelper.getNode StreetAddressData.CODE (node.getChildNodes)))
    (setv self.code (DomNodeHelper.getTextNodeValue codeNode))
    (setv countryNode (DomSearchHelper.getNode StreetAddressData.COUNTRY (node.getChildNodes)))
    (setv self.country (DomNodeHelper.getTextNodeValue countryNode))
    (self.log)
    None)
  (defn _constructor1_2 [self #^ StreetAddress streetAddress]
    (__class__._init_fields self)
    (setv self.id (streetAddress.getId))
    (setv self.name (streetAddress.getName))
    (setv self.street (streetAddress.getStreet))
    (setv self.city (streetAddress.getCity))
    (setv self.state (streetAddress.getState))
    (setv self.code (streetAddress.getCode))
    (setv self.country (streetAddress.getCountry))
    (setv self.isDefault_field (java_predicate streetAddress "isDefault"))
    (self.log)
    None)
  (defn _constructor1_3 [self #^ HttpServletRequest request]
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (__class__._init_fields self)
    (self.setId (request.getParameter StreetAddressData.ID))
    (self.setName (request.getParameter StreetAddressData.NAME))
    (self.setStreet (request.getParameter StreetAddressData.STREET))
    (self.setCity (request.getParameter StreetAddressData.CITY))
    (self.setState (request.getParameter StreetAddressData.STATE))
    (self.setCode (request.getParameter StreetAddressData.CODE))
    (self.setCountry (request.getParameter StreetAddressData.COUNTRY))
    (self.log)
    None)
  (defn _constructor6 [self #^ str name #^ str street #^ str city #^ str state #^ str code #^ str country]
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.street street)
    (setv self.city city)
    (setv self.state state)
    (setv self.code code)
    (setv self.country country)
    (self.log)
    None)
  (defn _constructor1_4 [self #^ HashMap address]
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (setv self.id (address.get StreetAddressData.ID))
    (setv self.name (address.get StreetAddressData.NAME))
    (setv self.street (address.get StreetAddressData.STREET))
    (setv self.city (address.get StreetAddressData.CITY))
    (setv self.state (address.get StreetAddressData.STATE))
    (setv self.code (address.get StreetAddressData.CODE))
    (setv self.country (address.get StreetAddressData.COUNTRY))
    (setv def_ (address.get StreetAddressData.DEFAULT))
    (if (and (is-not def_ None) (= (java_compare_to def_ StreetAddressData.DEFAULT) 0))
      (setv self.isDefault_field True)
      (setv self.isDefault_field False))
    (self.log)
    None)
  (defn log [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
      (self.logUtil.putF (+ "Created Address: \n" (java_str (self.toHashMap))) self "log"))
    None)
  (defn setId [self #^ str id]
    (setv self.id id)
    None)
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn setStreet [self #^ str value]
    (setv self.street value)
    None)
  (defn setCity [self #^ str value]
    (setv self.city value)
    None)
  (defn setState [self #^ str value]
    (setv self.state value)
    None)
  (defn setCode [self #^ str value]
    (setv self.code value)
    None)
  (defn setCountry [self #^ str value]
    (setv self.country value)
    None)
  (defn getName [self]
    (return self.name))
  (defn getStreet [self]
    (return self.street))
  (defn getCity [self]
    (return self.city))
  (defn getState [self]
    (return self.state))
  (defn getCode [self]
    (return self.code))
  (defn getCountry [self]
    (return self.country))
  (defn getId [self]
    (return self.id))
  (defn isDefault [self]
    (return self.isDefault_field))
  (defn isEmpty [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (when (and (is (self.getName) None) (= (java_compare_to (self.getName) EMPTY_STRING) 0) (is (self.getStreet) None) (= (java_compare_to (self.getStreet) EMPTY_STRING) 0) (is (self.getCity) None) (= (java_compare_to (self.getCity) EMPTY_STRING) 0) (is (self.getState) None) (= (java_compare_to (self.getState) EMPTY_STRING) 0) (is (self.getCode) None) (= (java_compare_to (self.getCode) EMPTY_STRING) 0) (is (self.getCountry) None) (= (java_compare_to (self.getCountry) EMPTY_STRING) 0))
      (return True))
    (return False))
  (defn isValid [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (when (or (is (self.getName) None) (= (java_compare_to (self.getName) EMPTY_STRING) 0) (is (self.getStreet) None) (= (java_compare_to (self.getStreet) EMPTY_STRING) 0) (is (self.getCity) None) (= (java_compare_to (self.getCity) EMPTY_STRING) 0) (is (self.getState) None) (= (java_compare_to (self.getState) EMPTY_STRING) 0) (is (self.getCode) None) (= (java_compare_to (self.getCode) EMPTY_STRING) 0) (is (self.getCountry) None) (= (java_compare_to (self.getCountry) EMPTY_STRING) 0))
      (return False))
    (return True))
  (defn validationInfo [self]
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Address Failed To Validate - All fields must contain data.<br></br>")
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (not (stringValidationUtil.isValidRequired (self.getName) StreetAddressData.MIN StreetAddressData.MAX))
      (stringBuffer.append "Please enter a valid name")
      (stringBuffer.append "<br></br>"))
    (when (not (stringValidationUtil.isValidRequired (self.getStreet) StreetAddressData.MIN StreetAddressData.MAX))
      (stringBuffer.append "Please enter a valid street")
      (stringBuffer.append "<br></br>"))
    (when (not (stringValidationUtil.isValidRequired (self.getCity) StreetAddressData.MIN StreetAddressData.MAX))
      (stringBuffer.append "Please enter a valid city")
      (stringBuffer.append "<br></br>"))
    (when (not (stringValidationUtil.isValidRequired (self.getState) StreetAddressData.MIN StreetAddressData.MAX))
      (stringBuffer.append "Please enter a valid state")
      (stringBuffer.append "<br></br>"))
    (when (not (stringValidationUtil.isValidRequired (self.getCode) StreetAddressData.MIN StreetAddressData.MAX))
      (stringBuffer.append "Please enter a valid zipcode")
      (stringBuffer.append "<br></br>"))
    (when (not (stringValidationUtil.isValidRequired (self.getCountry) StreetAddressData.MIN StreetAddressData.MAX))
      (stringBuffer.append "Please enter a valid country")
      (stringBuffer.append "<br></br>"))
    (return (str stringBuffer)))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv node (document.createElement StreetAddressData.FORM))
      (node.appendChild (self.toXmlNode document))
      (return node)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self "toValidationInfoNode" e))
        (return None)))
    None)
  (defn toHashMap [self]
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put StreetAddressData.ID self.id)
    (hashMap.put StreetAddressData.NAME self.name)
    (hashMap.put StreetAddressData.STREET self.street)
    (hashMap.put StreetAddressData.CITY self.city)
    (hashMap.put StreetAddressData.STATE self.state)
    (hashMap.put StreetAddressData.CODE self.code)
    (hashMap.put StreetAddressData.COUNTRY self.country)
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv stringUtil (StringUtil.getInstance))
    (setv hashMap (self.toHashMap))
    (setv keySet (hashMap.keySet))
    (setv keyArray (keySet.toArray))
    (setv size (len keyArray))
    (setv node (document.createElement StreetAddressData.ADDRESS))
    (for [i (range 0 size)]
      (setv name (get keyArray i))
      (setv value (stringUtil.getNonNull (hashMap.get name)))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document name value)))
    (return node)))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

