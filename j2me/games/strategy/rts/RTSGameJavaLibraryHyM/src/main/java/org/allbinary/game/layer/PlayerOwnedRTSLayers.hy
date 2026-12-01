; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(defclass PlayerOwnedRTSLayers []
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.rtsLayerList (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "All: ")
    (stringBuffer.appendint (self.rtsLayerList.size))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

