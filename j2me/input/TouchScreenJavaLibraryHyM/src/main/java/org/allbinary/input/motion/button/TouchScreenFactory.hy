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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TouchScreenFactory []
  (setv #^ TouchScreenFactory SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "touch" (vars self))
      (setv self.touch False))
    (when (not-in "multiTouch" (vars self))
      (setv self.multiTouch False))
    (when (not-in "multiTouchDistinct" (vars self))
      (setv self.multiTouchDistinct False))
    (setv self.touchScreenType (. (TouchScreenTypesFactory.getInstance) NOTOUCH))
    None)
  (defn __init__ [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (try
      (self.setTouch True)
      (self.setMultiTouch False)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION TouchScreenFactory.SINGLETON commonStrings.GET_INSTANCE e)))
    None)
  (defn [staticmethod] getInstance []
    (return TouchScreenFactory.SINGLETON))
  (defn setMultiTouch [self #^ bool multiTouch]
    (setv self.multiTouch multiTouch)
    None)
  (defn isMultiTouch [self]
    (return self.multiTouch))
  (defn setTouch [self #^ bool touch]
    (setv self.touch touch)
    None)
  (defn isTouch [self]
    (return self.touch))
  (defn setMultiTouchDistinct [self #^ bool multiTouchDistinct]
    (setv self.multiTouchDistinct multiTouchDistinct)
    None)
  (defn isMultiTouchDistinct [self]
    (return self.multiTouchDistinct))
  (defn setTouchScreenType [self #^ TouchScreenType touchScreenType]
    (setv self.touchScreenType touchScreenType)
    None)
  (defn getTouchScreenType [self]
    (return self.touchScreenType))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "TouchScreen: ")
    (stringBuffer.appendboolean (java_predicate self "isTouch"))
    (stringBuffer.append " MultiTouch: ")
    (stringBuffer.appendboolean (java_predicate self "isMultiTouch"))
    (stringBuffer.append " Distinct MultiTouch: ")
    (stringBuffer.appendboolean (java_predicate self "isMultiTouchDistinct"))
    (stringBuffer.append " TouchScreenType: ")
    (stringBuffer.append (. (StringUtil.getInstance) (toString (self.getTouchScreenType))))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.input.motion.button.TouchScreenTypesFactory [TouchScreenTypesFactory])
(defn _TouchScreenFactory_SINGLETON []
  (return (TouchScreenFactory)))

(lazy_static TouchScreenFactory "SINGLETON" _TouchScreenFactory_SINGLETON)

