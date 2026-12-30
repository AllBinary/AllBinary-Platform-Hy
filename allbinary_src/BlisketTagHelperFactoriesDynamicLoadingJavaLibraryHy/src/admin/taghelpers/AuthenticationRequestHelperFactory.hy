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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import admin.taghelpers.TagHelperFactoryInterface [TagHelperFactoryInterface])
(defclass AuthenticationRequestHelperFactory [TagHelperFactoryInterface]
  (setv #^ str CLASSNAME "admin.taghelpers.AuthenticationRequestHelper")
  (setv #^ str FACTORYNAME "AuthenticationRequestHelperFactory")
  (defn __init__ [self]
    None)
  (defn getInstance_j2_1 [self #^ HashMap hashMap #^ PageContext pageContext]
    (import admin.taghelpers.HelperFactory [HelperFactory])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (return (HelperFactory.getInstance AuthenticationRequestHelperFactory.FACTORYNAME AuthenticationRequestHelperFactory.CLASSNAME hashMap pageContext)))
  (defn getInstance_j2_2 [self #^ HashMap hashMap #^ HttpServletRequest httpServletRequest]
    (import admin.taghelpers.HelperFactory [HelperFactory])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (return (HelperFactory.getInstance AuthenticationRequestHelperFactory.FACTORYNAME AuthenticationRequestHelperFactory.CLASSNAME hashMap httpServletRequest)))
  (defn getInstance [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HashMap")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "PageContext")))))
      (return ((. (get __class__.__dict__ "getInstance_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "getInstance_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from javax.servlet.http.HttpServletRequest import HttpServletRequest

