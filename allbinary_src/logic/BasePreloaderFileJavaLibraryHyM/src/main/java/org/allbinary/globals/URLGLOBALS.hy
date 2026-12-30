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
; package org.allbinary.globals
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass URLGLOBALS []
  (setv #^ UrlGlobalsInterface urlGlobalsInterface None)
  (defn [staticmethod] init [#^ UrlGlobalsInterface urlGlobalsInterface]
    (setv URLGLOBALS.urlGlobalsInterface urlGlobalsInterface)
    None)
  (defn [staticmethod] isTestingMode []
    (return (java_predicate URLGLOBALS.urlGlobalsInterface "isTestingMode")))
  (defn [staticmethod] getWebappPath []
    (return (URLGLOBALS.urlGlobalsInterface.getWebappPath)))
  (defn [staticmethod] getTestHtmlPath []
    (return (URLGLOBALS.urlGlobalsInterface.getTestHtmlPath)))
  (defn [staticmethod] getMainPath []
    (return (URLGLOBALS.urlGlobalsInterface.getMainPath))))

(defn _URLGLOBALS_urlGlobalsInterface []
  (import org.allbinary.globals.AppUrlGlobals [AppUrlGlobals])
  (return AppUrlGlobals.NULL_APP_URL_GLOBALS))

(lazy_static URLGLOBALS "urlGlobalsInterface" _URLGLOBALS_urlGlobalsInterface)

