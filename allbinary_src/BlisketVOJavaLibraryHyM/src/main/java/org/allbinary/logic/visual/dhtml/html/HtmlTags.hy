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
; package org.allbinary.logic.visual.dhtml.html
(import __future__ [annotations])
(defclass HtmlTags []
  (defn _init_fields [self]
    (when (not-in "htmlTagVector" (vars self))
      (setv self.htmlTagVector None))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.htmlTagVector (BasicArrayListD))
    None)
  (defn get [self index]
    (return (self.htmlTagVector.get index)))
  (defn add [self htmlTag]
    (self.htmlTagVector.add htmlTag)
    None)
  (defn size [self]
    (return (self.htmlTagVector.size))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil

