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
; package org.allbinary.logic.control.contraints.size
(import __future__ [annotations])
(import org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface [TwoDimensionalConstraintInterface])
(defclass TwoDimensionalConstraint [TwoDimensionalConstraintInterface]
  (defn _init_fields [self]
    (when (not-in "widthSizeConstraintInterface" (vars self))
      (setv self.widthSizeConstraintInterface None))
    (when (not-in "heightSizeConstraintInterface" (vars self))
      (setv self.heightSizeConstraintInterface None))
    None)
  (defn __init__ [self node]
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    None)
  (defn getHeight [self]
    (return self.heightSizeConstraintInterface))
  (defn getWidth [self]
    (return self.widthSizeConstraintInterface))
  (defn setHeight [self heightSizeConstraintInterface]
    (setv self.heightSizeConstraintInterface heightSizeConstraintInterface)
    None)
  (defn setWidth [self widthSizeConstraintInterface]
    (setv self.widthSizeConstraintInterface widthSizeConstraintInterface)
    None))

; from org.w3c.dom.Node import Node

