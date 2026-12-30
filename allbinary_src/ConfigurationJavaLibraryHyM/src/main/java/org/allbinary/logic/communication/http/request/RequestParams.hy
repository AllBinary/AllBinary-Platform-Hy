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
; package org.allbinary.logic.communication.http.request
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
;Note: if request is destroyed or messed up this will not work. Use fileRequestParams
(defclass RequestParams []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "map" (vars self))
      (setv self.map None))
    (setv self.KEY "Key: ")
    (setv self.VALUE " Value: ")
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
    (__class__._init_fields self)
    (self.logUtil.putF "New RequestParams Size: 0" self self.commonStrings.CONSTRUCTOR)
    None)
  (defn _constructor1_1 [self #^ HttpServletRequest request]
    (__class__._init_fields self)
    (setv self.map (request.getParameterMap))
    (self.logUtil.putF (+ "RequestParams Size: " (str (. (self.getMap) (keySet) (size)))) self self.commonStrings.CONSTRUCTOR)
    None)
  (defn _constructor1_2 [self #^ PageContext pageContext]
    (__class__._init_fields self)
    (setv self.map (. (pageContext.getRequest) (getParameterMap)))
    (self.logUtil.putF (+ "Request Params Size: " (str (. (self.getMap) (keySet) (size)))) self self.commonStrings.CONSTRUCTOR)
    None)
  (defn setMap [self #^ Map map]
    (import java.util.Map [Map])
    (setv self.map map)
    None)
  (defn getMap [self]
    (import java.util.Map [Map])
    (return self.map))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.communication.http.request.RequestData [RequestData])
    (import org.allbinary.logic.communication.http.request.RequestData [RequestData])
    (import java.util.Set [Set])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (try
      (setv node (document.createElement RequestData.REQUEST))
      (setv stringBuffer (StringMaker))
      (setv keys (self.map.keySet))
      (setv keyArray (keys.toArray))
      (setv size (len keyArray))
      (for [i (range 0 size)]
        (setv key (get keyArray i))
        (setv values (self.map.get key))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append self.KEY)
        (stringBuffer.append key)
        (stringBuffer.append self.VALUE)
        (stringBuffer.append (get values 0))
        (self.logUtil.putF (str stringBuffer) self "toXmlNode(document)")
        (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j4_1" ModDomHelper.createNameValueNodes) document RequestData.PARAMETER (java_new_string key) (java_new_string (get values 0)))))
      (return node)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "toXmlNode(document)" e)
        (return None)))
    None)
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv keys (self.map.keySet))
    (setv keyArray (keys.toArray))
    (setv size (len keyArray))
    (setv stringBuffer (StringMaker))
    (for [i (range 0 size)]
      (setv key (get keyArray i))
      (setv values (self.map.get key))
      (hashMap.put (java_new_string key) (java_new_string (get values 0))))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append "RequestParams: ")
    (stringBuffer.append (str self.map))
    (stringBuffer.append "\ntoHashMap: ")
    (stringBuffer.append (str hashMap))
    (self.logUtil.putF (str stringBuffer) self "toHashMap()")
    (return hashMap)))

; from java.util.HashMap import HashMap
; from java.util.Map import Map
; from java.util.Set import Set
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

