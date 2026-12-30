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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass InterfaceUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] viewAll [#^ type myClass #^ str lineBreak]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv interfaces (myClass.getInterfaces))
    (stringBuffer.append lineBreak)
    (stringBuffer.append "Interfaces: ")
    (stringBuffer.append lineBreak)
    (for [index (range 0 (len interfaces))]
      (stringBuffer.append "Interface: ")
      (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (get interfaces index))))
      (stringBuffer.append lineBreak))
    (return (str stringBuffer)))
  (defn [staticmethod] getClass [#^ str interfaceName #^ (get list type) interfaces]
    (when (and (is-not interfaceName None) (is-not interfaces None) (> (len interfaces) 0))
      (for [index (range 0 (len interfaces))]
        (when (>= (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (get interfaces index)) (find interfaceName)) 0)
          (return (get interfaces index)))))
    (return None))
  (defn [staticmethod] isImplemented_j2_1 [#^ type clazz #^ object anyType]
    (setv classes (. (type anyType) (getInterfaces)))
    (for [index (range 0 (len classes))]
      (when (= (java_compare_to (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name clazz)) (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (get classes index)))) 0)
        (return True)))
    (return False))
  (defn [staticmethod] isImplemented_j2_2 [#^ str className #^ object anyType]
    (setv classes (. (type anyType) (getInterfaces)))
    (for [index (range 0 (len classes))]
      (when (= (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (get classes index)) (find className)) 0)
        (return True)))
    (return False))
  (defn [staticmethod] isImplemented [#* args]
    (when (and (= (len args) 2) True (not (isinstance (get args 0) #(str list int float))))
      (return (InterfaceUtil.isImplemented_j2_1 #* args)))
    (when (= (len args) 2)
      (return (InterfaceUtil.isImplemented_j2_2 #* args)))
    (return ((getattr InterfaceUtil (+ "isImplemented_j" (str (len args)))) #* args)))
  (defn [staticmethod] isImplementedView [#^ type clazz #^ object anyType]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (setv classes (. (type anyType) (getInterfaces)))
    (stringBuffer.append "isImplementedView: \n")
    (for [index (range 0 (len classes))]
      (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name clazz)))
      (stringBuffer.append " should be = ")
      (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (get classes index))))
      (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (get classes index))))
      (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE)))
    (return (str stringBuffer))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

