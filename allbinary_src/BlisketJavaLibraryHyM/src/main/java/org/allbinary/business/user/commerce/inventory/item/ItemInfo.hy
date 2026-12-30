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
; package org.allbinary.business.user.commerce.inventory.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ItemInfo []
  (defn _init_fields [self]
    (when (not-in "type_" (vars self))
      (setv self.type_ None))
    (when (not-in "view" (vars self))
      (setv self.view None))
    (when (not-in "data" (vars self))
      (setv self.data None))
    (when (not-in "creationDate" (vars self))
      (setv self.creationDate None))
    (when (not-in "lastModified" (vars self))
      (setv self.lastModified None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None))


