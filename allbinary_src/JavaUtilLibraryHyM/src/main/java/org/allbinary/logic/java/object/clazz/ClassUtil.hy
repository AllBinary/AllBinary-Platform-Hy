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
; package org.allbinary.logic.java.anyType.clazz
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass ClassUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] viewAll_j2_1 [#^ object anyType #^ str lineBreak]
    (if (is-not anyType None)
      (return (ClassUtil.viewAll (type anyType) lineBreak))
      (return "Object Null"))
    None)
  (defn [staticmethod] viewAll_j2_2 [#^ type myClass #^ str lineBreak]
    (import org.allbinary.logic.java.anyType.ConstructorUtil [ConstructorUtil])
    (import org.allbinary.logic.java.anyType.InterfaceUtil [InterfaceUtil])
    (import org.allbinary.logic.java.anyType.MethodUtil [MethodUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (if (is-not myClass None)
      (do
        (setv stringBuffer (StringMaker))
        (setv classes (myClass.getClasses))
        (stringBuffer.append lineBreak)
        (stringBuffer.append "Class: ")
        (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name myClass)))
        (stringBuffer.append " uses ")
        (stringBuffer.appendint (len classes))
        (stringBuffer.append " other classes")
        (stringBuffer.append lineBreak)
        (stringBuffer.append lineBreak)
        (stringBuffer.append "Classes: ")
        (stringBuffer.append lineBreak)
        (for [index (range 0 (len classes))]
          (stringBuffer.append "Class: ")
          (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (get classes index))))
          (stringBuffer.append lineBreak))
        (stringBuffer.append (InterfaceUtil.viewAll myClass lineBreak))
        (stringBuffer.append lineBreak)
        (stringBuffer.append (ConstructorUtil.viewAll myClass lineBreak))
        (stringBuffer.append lineBreak)
        (stringBuffer.append (MethodUtil.viewAll myClass lineBreak))
        (return (str stringBuffer)))
      (return "Class Null"))
    None)
  (defn [staticmethod] viewAll [#* args]
    (when (and (= (len args) 2) True (not (isinstance (get args 0) #(str list int float))) (or (is (get args 1) None) (isinstance (get args 1) str)))
      (return (ClassUtil.viewAll_j2_2 #* args)))
    (when (= (len args) 2)
      (return (ClassUtil.viewAll_j2_1 #* args)))
    (return ((getattr ClassUtil (+ "viewAll_j" (str (len args)))) #* args))))

; from org.allbinary.logic.java.anyType.ConstructorUtil import ConstructorUtil
; from org.allbinary.logic.java.anyType.InterfaceUtil import InterfaceUtil
; from org.allbinary.logic.java.anyType.MethodUtil import MethodUtil
; from org.allbinary.logic.string.StringMaker import StringMaker

