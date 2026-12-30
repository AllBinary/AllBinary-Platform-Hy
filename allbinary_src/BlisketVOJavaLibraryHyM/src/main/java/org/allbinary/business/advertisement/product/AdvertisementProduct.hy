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
; package org.allbinary.business.advertisement.product
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.advertisement.product.AdvertisementProductInterface [AdvertisementProductInterface])
(defclass AdvertisementProduct [AdvertisementProductInterface]
  (defn _init_fields [self]
    (when (not-in "type_" (vars self))
      (setv self.type_ None))
    (when (not-in "link" (vars self))
      (setv self.link None))
    (when (not-in "number" (vars self))
      (setv self.number 0))
    (when (not-in "constraint" (vars self))
      (setv self.constraint None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getType [self]
    (return self.type_))
  (defn getLink [self]
    (return self.link))
  (defn getNumber [self]
    (return self.number))
  (defn getTwoDimensionalConstraint [self]
    (import org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface [TwoDimensionalConstraintInterface])
    (return self.constraint)))

; from org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface import TwoDimensionalConstraintInterface

