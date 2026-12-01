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
; package org.allbinary.globals
(import __future__ [annotations])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass UrlGlobalsView [DomNodeInterface]
  (defn __init__ [self]
    None)
  (defn toXmlNode [self document]
    (import org.allbinary.globals.UrlGlobalsData [UrlGlobalsData])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.globals.UrlGlobalsData [UrlGlobalsData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put UrlGlobalsData.WEBAPPPATH (URLGLOBALS.getWebappPath))
    (setv node (ModDomHelper.createNameValueNodes document UrlGlobalsData.NAME hashMap))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

