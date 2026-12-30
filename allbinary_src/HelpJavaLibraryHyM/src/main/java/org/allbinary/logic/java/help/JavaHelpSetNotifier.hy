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
; package org.allbinary.logic.java.help
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass JavaHelpSetNotifier []
  (setv #^ BasicArrayList vector None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] get []
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return JavaHelpSetNotifier.vector))
  (defn [staticmethod] isNotified [#^ HelpSet helpSet]
    (import java.net.URL [URL])
    (setv isNotified False)
    (setv url (helpSet.getHelpSetURL))
    (setv size (JavaHelpSetNotifier.vector.size))
    (setv urlArray (JavaHelpSetNotifier.vector.toArray))
    (for [i (range 0 size)]
      (setv nextURL (get urlArray i))
      (when (= (java_compare_to (str url) (str nextURL)) 0)
        (setv isNotified True)))
    (JavaHelpSetNotifier.vector.add url)
    (return isNotified)))

; from java.net.URL import URL
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.help.HelpSet import HelpSet
(defn _JavaHelpSetNotifier_vector []
  (import org.allbinary.util.BasicArrayList [BasicArrayList])
  (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
  (return (BasicArrayListD)))

(lazy_static JavaHelpSetNotifier "vector" _JavaHelpSetNotifier_vector)

