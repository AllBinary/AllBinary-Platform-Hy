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
; package org.allbinary.logic.communication.java.vm.stats
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsMapping [JvmStatisticsMapping])
(defclass [java_inherited_overloads] JvmStatisticsView [#* (java_bases JvmStatisticsMapping DomNodeInterface)]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn toXmlNode [self document]
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hashMap (self.toHashMap))
    (setv node (ModDomHelper.createNameValueNodes document JvmStatisticsData.NAME hashMap))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

