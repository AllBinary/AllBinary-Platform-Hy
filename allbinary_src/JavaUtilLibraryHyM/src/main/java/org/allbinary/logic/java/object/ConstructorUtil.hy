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
(defclass ConstructorUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] viewAll [#^ type myClass #^ str lineBreak]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv constructor (myClass.getConstructors))
    (stringBuffer.append "Constructors: ")
    (stringBuffer.append lineBreak)
    (for [index (range 0 (len constructor))]
      (stringBuffer.append (ConstructorUtil.view (get constructor index) lineBreak)))
    (return (str stringBuffer)))
  (defn [staticmethod] view [#^ Constructor constructor #^ str lineBreak]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (if (is-not constructor None)
      (do
        (setv commonSeps (CommonSeps.getInstance))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append (constructor.getName))
        (setv classes (constructor.getParameterTypes))
        (for [index (range 0 (len classes))]
          (stringBuffer.append commonSeps.SPACE)
          (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (get classes index))))
          (stringBuffer.append commonSeps.COLON)
          (stringBuffer.appendint index))
        (stringBuffer.append lineBreak)
        (return (str stringBuffer)))
      (return "Constructor Null"))
    None))

; from java.lang.reflect.Constructor import Constructor
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

