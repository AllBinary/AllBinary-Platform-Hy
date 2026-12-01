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
; package org.allbinary.input.automation.module.generic.configuration.profile.actions
(import __future__ [annotations])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass GenericProfileAction [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "genericProfileActionScript" (vars self))
      (setv self.genericProfileActionScript None))
    (when (not-in "genericProfileActionJPanel" (vars self))
      (setv self.genericProfileActionJPanel None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor2 [self genericProfileActionJPanel node]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData [GenericProfileActionData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript [GenericProfileActionScript])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv actionNameNode (DomSearchHelper.getNode GenericProfileActionData.NAME (node.getChildNodes)))
    (if (is-not actionNameNode None)
      (setv self.name (DomNodeHelper.getTextNodeValue actionNameNode))
      (raise (Exception "Profile Action Name Node Null")))
    (self.setGenericProfileActionScript (GenericProfileActionScript self.genericProfileActionJPanel node))
    None)
  (defn _constructor1 [self name]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript [GenericProfileActionScript])
    (__class__._init_fields self)
    (setv self.name name)
    (self.setGenericProfileActionScript (GenericProfileActionScript self.genericProfileActionJPanel))
    None)
  (defn getName [self]
    (return self.name))
  (defn setName [self name]
    (setv self.name name)
    None)
  (defn toHashMap [self]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData [GenericProfileActionData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put GenericProfileActionData.NAME self.name)
    (self.logUtil.putF (+ "HashMap: " (str hashMap)) self "toHashMap()")
    (return hashMap))
  (defn toXmlNode [self document]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData [GenericProfileActionData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (ModDomHelper.createNodeWithValueNodes document GenericProfileActionData.NAME (self.toHashMap)))
    (node.appendChild (. (self.getGenericProfileActionScript) (toXmlNode document)))
    (return node))
  (defn getGenericProfileActionScript [self]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript [GenericProfileActionScript])
    (return self.genericProfileActionScript))
  (defn setGenericProfileActionScript [self genericProfileActionScript]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript [GenericProfileActionScript])
    (setv self.genericProfileActionScript genericProfileActionScript)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript import GenericProfileActionScript
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

