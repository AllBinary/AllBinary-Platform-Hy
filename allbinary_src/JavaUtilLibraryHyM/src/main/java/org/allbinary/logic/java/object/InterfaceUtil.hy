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
; package org.allbinary.logic.java.anyType
(import __future__ [annotations])
(defclass InterfaceUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] viewAll [myClass lineBreak]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv interfaces (myClass.getInterfaces))
    (stringBuffer.append lineBreak)
    (stringBuffer.append "Interfaces: ")
    (stringBuffer.append lineBreak)
    (for [index (range 0 (len interfaces))]
      (stringBuffer.append "Interface: ")
      (stringBuffer.append (. (get interfaces index) (getName)))
      (stringBuffer.append lineBreak))
    (return (str stringBuffer)))
  (defn [staticmethod] getClass [interfaceName interfaces]
    (when (and (is-not interfaceName None) (is-not interfaces None) (> (len interfaces) 0))
      (for [index (range 0 (len interfaces))]
        (when (>= (. (get interfaces index) (getName) (indexOf interfaceName)) 0)
          (return (get interfaces index)))))
    (return None))
  (defn [staticmethod] isImplemented_j2_1 [clazz anyType]
    (setv classes (. (type anyType) (getInterfaces)))
    (for [index (range 0 (len classes))]
      (when (= (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name clazz) (compareTo (. (get classes index) (getName)))) 0)
        (return True)))
    (return False))
  (defn [staticmethod] isImplemented_j2_2 [className anyType]
    (setv classes (. (type anyType) (getInterfaces)))
    (for [index (range 0 (len classes))]
      (when (= (. (get classes index) (getName) (indexOf className)) 0)
        (return True)))
    (return False))
  (defn [staticmethod] isImplemented [#* args]
    (when (and (= (len args) 2) True (not (isinstance (get args 0) #(str list int float))))
      (return (InterfaceUtil.isImplemented_j2_1 #* args)))
    (when (= (len args) 2)
      (return (InterfaceUtil.isImplemented_j2_2 #* args)))
    (return ((getattr InterfaceUtil (+ "isImplemented_j" (str (len args)))) #* args)))
  (defn [staticmethod] isImplementedView [clazz anyType]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (setv classes (. (type anyType) (getInterfaces)))
    (stringBuffer.append "isImplementedView: \n")
    (for [index (range 0 (len classes))]
      (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name clazz)))
      (stringBuffer.append " should be = ")
      (stringBuffer.append (. (get classes index) (getName)))
      (stringBuffer.append (. (get classes index) (getName)))
      (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE)))
    (return (str stringBuffer))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

