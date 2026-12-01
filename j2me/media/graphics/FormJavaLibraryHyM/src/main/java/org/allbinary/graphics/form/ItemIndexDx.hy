; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ItemIndexDx []
  (setv #^ ItemIndexDx instance None)
  (defn [staticmethod] getInstance []
    (return ItemIndexDx.instance))
  (defn getDx [self index item dx dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return 0)))

; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
(defn _ItemIndexDx_instance []
  (return (ItemIndexDx)))

(lazy_static ItemIndexDx "instance" _ItemIndexDx_instance)

