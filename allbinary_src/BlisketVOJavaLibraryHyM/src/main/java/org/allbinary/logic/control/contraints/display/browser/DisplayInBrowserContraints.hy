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
; package org.allbinary.logic.control.contraints.display.browser
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface [DisplayInBrowserContraintsInterface])
(defclass DisplayInBrowserContraints [DisplayInBrowserContraintsInterface]
  (defn _init_fields [self]
    (when (not-in "frameable" (vars self))
      (setv self.frameable False))
    (when (not-in "mountable" (vars self))
      (setv self.mountable False))
    (when (not-in "quickFrameable" (vars self))
      (setv self.quickFrameable False))
    (when (not-in "mountedLink" (vars self))
      (setv self.mountedLink None))
    None)
  (defn __init__ [self #^ Node node]
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    None)
  (defn isMountable [self]
    (return self.mountable))
  (defn setMountable [self #^ bool mountable]
    (setv self.mountable mountable)
    None)
  (defn isFrameable [self]
    (return self.frameable))
  (defn setFrameable [self #^ bool frameable]
    (setv self.frameable frameable)
    None)
  (defn isQuickFrameable [self]
    (return self.quickFrameable))
  (defn setQuickFrameable [self #^ bool quickFrameable]
    (setv self.quickFrameable quickFrameable)
    None)
  (defn getMountedLink [self]
    (return self.mountedLink))
  (defn setMountedLink [self #^ str mountedLink]
    (setv self.mountedLink mountedLink)
    None))

; from org.w3c.dom.Node import Node

