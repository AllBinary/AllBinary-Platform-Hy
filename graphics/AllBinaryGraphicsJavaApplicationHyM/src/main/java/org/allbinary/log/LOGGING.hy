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
; package org.allbinary.log
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LOGGING []
  (setv #^ BasicArrayList logging None)
  (setv #^ LOGGING GRAPHICSPAINT None)
  (setv #^ LOGGING GRAPHICSCREATION None)
  (setv #^ LOGGING GRAPHICSDELETION None)
  (setv #^ LOGGING LOADINGERROR None)
  (setv #^ LOGGING MENUEVENT None)
  (setv #^ LOGGING MOUSEEVENT None)
  (setv #^ LOGGING KEYEVENT None)
  (setv #^ LOGGING ACTIONEVENT None)
  (setv #^ LOGGING ADJUSTMENTEVENT None)
  (setv #^ LOGGING COMPONENTEVENT None)
  (setv #^ LOGGING CONTAINEREVENT None)
  (setv #^ LOGGING FOCUSEVENT None)
  (setv #^ LOGGING HIERARCHYEVENT None)
  (setv #^ LOGGING INPUTEVENT None)
  (setv #^ LOGGING INVOCATIONEVENT None)
  (setv #^ LOGGING ITEMEVENT None)
  (setv #^ LOGGING PAINTEVENT None)
  (setv #^ LOGGING TEXTEVENT None)
  (setv #^ LOGGING WINDOWEVENT None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self #^ str value]
    (__class__._init_fields self)
    (setv self.name value)
    (LOGGING.logging.add value)
    None)
  (defn [staticmethod] contains [#^ LOGGING logType]
    (return (LOGGING.logging.contains (str logType))))
  (defn toString [self]
    (return self.name))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
(defn _LOGGING_logging []
  (import org.allbinary.util.BasicArrayList [BasicArrayList])
  (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
  (return (BasicArrayListD)))

(lazy_static LOGGING "logging" _LOGGING_logging)
(defn _LOGGING_GRAPHICSPAINT []
  (return (LOGGING "Graphics Paint")))

(lazy_static LOGGING "GRAPHICSPAINT" _LOGGING_GRAPHICSPAINT)
(defn _LOGGING_GRAPHICSCREATION []
  (return (LOGGING "Graphics Creation")))

(lazy_static LOGGING "GRAPHICSCREATION" _LOGGING_GRAPHICSCREATION)
(defn _LOGGING_GRAPHICSDELETION []
  (return (LOGGING "Graphics Deletion")))

(lazy_static LOGGING "GRAPHICSDELETION" _LOGGING_GRAPHICSDELETION)
(defn _LOGGING_LOADINGERROR []
  (return (LOGGING "Loading Error")))

(lazy_static LOGGING "LOADINGERROR" _LOGGING_LOADINGERROR)
(defn _LOGGING_MENUEVENT []
  (return (LOGGING "Menu Action Event")))

(lazy_static LOGGING "MENUEVENT" _LOGGING_MENUEVENT)
(defn _LOGGING_MOUSEEVENT []
  (return (LOGGING "Mouse Action Event")))

(lazy_static LOGGING "MOUSEEVENT" _LOGGING_MOUSEEVENT)
(defn _LOGGING_KEYEVENT []
  (return (LOGGING "Keyboard Action Event")))

(lazy_static LOGGING "KEYEVENT" _LOGGING_KEYEVENT)
(defn _LOGGING_ACTIONEVENT []
  (return (LOGGING "Action Event")))

(lazy_static LOGGING "ACTIONEVENT" _LOGGING_ACTIONEVENT)
(defn _LOGGING_ADJUSTMENTEVENT []
  (return (LOGGING "Adjustment Action Event")))

(lazy_static LOGGING "ADJUSTMENTEVENT" _LOGGING_ADJUSTMENTEVENT)
(defn _LOGGING_COMPONENTEVENT []
  (return (LOGGING "Component Action Event")))

(lazy_static LOGGING "COMPONENTEVENT" _LOGGING_COMPONENTEVENT)
(defn _LOGGING_CONTAINEREVENT []
  (return (LOGGING "Container Action Event")))

(lazy_static LOGGING "CONTAINEREVENT" _LOGGING_CONTAINEREVENT)
(defn _LOGGING_FOCUSEVENT []
  (return (LOGGING "Focus Action Event")))

(lazy_static LOGGING "FOCUSEVENT" _LOGGING_FOCUSEVENT)
(defn _LOGGING_HIERARCHYEVENT []
  (return (LOGGING "Hierarchy Action Event")))

(lazy_static LOGGING "HIERARCHYEVENT" _LOGGING_HIERARCHYEVENT)
(defn _LOGGING_INPUTEVENT []
  (return (LOGGING "Input Action Event")))

(lazy_static LOGGING "INPUTEVENT" _LOGGING_INPUTEVENT)
(defn _LOGGING_INVOCATIONEVENT []
  (return (LOGGING "Invocation Action Event")))

(lazy_static LOGGING "INVOCATIONEVENT" _LOGGING_INVOCATIONEVENT)
(defn _LOGGING_ITEMEVENT []
  (return (LOGGING "Item Action Event")))

(lazy_static LOGGING "ITEMEVENT" _LOGGING_ITEMEVENT)
(defn _LOGGING_PAINTEVENT []
  (return (LOGGING "Paint Action Event")))

(lazy_static LOGGING "PAINTEVENT" _LOGGING_PAINTEVENT)
(defn _LOGGING_TEXTEVENT []
  (return (LOGGING "Text Action Event")))

(lazy_static LOGGING "TEXTEVENT" _LOGGING_TEXTEVENT)
(defn _LOGGING_WINDOWEVENT []
  (return (LOGGING "Window Action Event")))

(lazy_static LOGGING "WINDOWEVENT" _LOGGING_WINDOWEVENT)

