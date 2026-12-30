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
; package org.allbinary.business.advertisement.area
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.advertisement.area.AdvertisementAreaConstraintsInterface [AdvertisementAreaConstraintsInterface])
(defclass AdvertisementAreaConstraints [AdvertisementAreaConstraintsInterface]
  (defn _init_fields [self]
    (when (not-in "displayInBrowserContraintsInterface" (vars self))
      (setv self.displayInBrowserContraintsInterface None))
    (when (not-in "twoDimensionConstraintsInterface" (vars self))
      (setv self.twoDimensionConstraintsInterface None))
    None)
  (defn __init__ [self #^ Document document]
    (import org.allbinary.business.advertisement.area.AdvertisementAreaData [AdvertisementAreaData])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints [DisplayInBrowserContraints])
    (import org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint [TwoDimensionalConstraint])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv node (DomSearchHelper.getNode (. (AdvertisementAreaData.getInstance) NAME) (document.getChildNodes)))
    (setv self.displayInBrowserContraintsInterface (DisplayInBrowserContraints node))
    (setv self.twoDimensionConstraintsInterface (TwoDimensionalConstraint node))
    None)
  (defn setDisplayInBrowserContraints [self #^ DisplayInBrowserContraintsInterface displayInBrowserContraintsInterface]
    (import org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface [DisplayInBrowserContraintsInterface])
    (setv self.displayInBrowserContraintsInterface displayInBrowserContraintsInterface)
    None)
  (defn getTwoDimensionContraints_j1 [self #^ TwoDimensionalConstraintInterface twoDimensionConstraintsInterface]
    (import org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface [TwoDimensionalConstraintInterface])
    (setv self.twoDimensionConstraintsInterface twoDimensionConstraintsInterface)
    None)
  (defn getDisplayInBrowserContraints [self]
    (import org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface [DisplayInBrowserContraintsInterface])
    (return self.displayInBrowserContraintsInterface))
  (defn getTwoDimensionContraints_j0 [self]
    (import org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface [TwoDimensionalConstraintInterface])
    (return self.twoDimensionConstraintsInterface))
  (defn getTwoDimensionContraints [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getTwoDimensionContraints_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getTwoDimensionContraints #* args)))))

; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints import DisplayInBrowserContraints
; from org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface import DisplayInBrowserContraintsInterface
; from org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint import TwoDimensionalConstraint
; from org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface import TwoDimensionalConstraintInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

