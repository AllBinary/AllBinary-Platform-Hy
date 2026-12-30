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
; package org.allbinary.data.tree.dom
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass URIResolverStrings []
  (setv #^ URIResolverStrings instance None)
  (defn _init_fields [self]
    (setv self.IMPORT_URL "/{import url}")
    (setv self.ATTEMPT "attempt to use xsl:import: href=")
    (setv self.BASE "\nBase= ")
    (setv self.NEW_PATH "\nNew path= ")
    (setv self.NOTE "\nNote: ")
    (setv self.URL_GLOBAL " is a urlglobal")
    (setv self.REQUIRED_EXTENSION "\nRequired Extension: ")
    (setv self.RESOLVE "resolve")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return URIResolverStrings.instance)))

(defn _URIResolverStrings_instance []
  (return (URIResolverStrings)))

(lazy_static URIResolverStrings "instance" _URIResolverStrings_instance)

