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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.visual.transform.info.TransformInfoFactoryInterface [TransformInfoFactoryInterface])
(defclass TransformInfoHttpStoreFactory [TransformInfoFactoryInterface]
  (setv #^ TransformInfoHttpStoreFactory instance None)
  (defn [staticmethod] getInstance_j0 []
    (return TransformInfoHttpStoreFactory.instance))
  (defn __init__ [self]
    None)
  (defn getInstance_j3 [self #^ HashMap databaseHashMap #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpStore [TransformInfoHttpStore])
    (import java.util.HashMap [HashMap])
    (return (TransformInfoHttpStore databaseHashMap propertiesHashMap pageContext)))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
(defn _TransformInfoHttpStoreFactory_instance []
  (return (TransformInfoHttpStoreFactory)))

(lazy_static TransformInfoHttpStoreFactory "instance" _TransformInfoHttpStoreFactory_instance)

