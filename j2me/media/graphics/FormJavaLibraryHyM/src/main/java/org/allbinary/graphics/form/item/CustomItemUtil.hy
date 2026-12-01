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
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CustomItemUtil []
  (setv #^ CustomItemUtil instance None)
  (defn _init_fields [self]
    (setv self.CUSTOM_ITEM_ARRAY (* [None] 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CustomItemUtil.instance)))

(defn _CustomItemUtil_instance []
  (return (CustomItemUtil)))

(lazy_static CustomItemUtil "instance" _CustomItemUtil_instance)

