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
(defclass ConstructorUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] viewAll [myClass lineBreak]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv constructor (myClass.getConstructors))
    (stringBuffer.append "Constructors: ")
    (stringBuffer.append lineBreak)
    (for [index (range 0 (len constructor))]
      (stringBuffer.append (ConstructorUtil.view (get constructor index) lineBreak)))
    (return (str stringBuffer)))
  (defn [staticmethod] view [constructor lineBreak]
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
          (stringBuffer.append (. (get classes index) (getName)))
          (stringBuffer.append commonSeps.COLON)
          (stringBuffer.appendint index))
        (stringBuffer.append lineBreak)
        (return (str stringBuffer)))
      (return "Constructor Null"))
    None))

; from java.lang.reflect.Constructor import Constructor
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

