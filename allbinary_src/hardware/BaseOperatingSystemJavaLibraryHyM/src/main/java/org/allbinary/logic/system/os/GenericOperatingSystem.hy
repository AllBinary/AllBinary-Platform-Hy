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
; package org.allbinary.logic.system.os
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.system.os.OperatingSystemInterface [OperatingSystemInterface])
(defclass GenericOperatingSystem [OperatingSystemInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.java.character.CharacterSet [CharacterSet])
    (when (not-in "osName" (vars self))
      (setv self.osName None))
    (when (not-in "osArch" (vars self))
      (setv self.osArch None))
    (when (not-in "osVersion" (vars self))
      (setv self.osVersion None))
    (setv self.characterSet (CharacterSet))
    (setv self.scalable False)
    None)
  (defn __init__ [self]
    (import org.allbinary.logic.system.os.SystemProperties [SystemProperties])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (__class__._init_fields self)
    (setv systemProperties (SystemProperties.getInstance))
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (setv EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (if (stringValidationUtil.isEmpty (systemProperties.getName))
      (setv self.osName EMPTY_STRING)
      (setv self.osName (systemProperties.getName)))
    (if (stringValidationUtil.isEmpty (systemProperties.getArch))
      (setv self.osArch EMPTY_STRING)
      (setv self.osArch (systemProperties.getArch)))
    (if (stringValidationUtil.isEmpty (systemProperties.getVersion))
      (setv self.osVersion EMPTY_STRING)
      (setv self.osVersion (systemProperties.getVersion)))
    None)
  (defn getName [self]
    (return self.osName))
  (defn getVersion [self]
    (return self.osVersion))
  (defn getArch [self]
    (return self.osArch))
  (defn getCharacterSet [self]
    (import org.allbinary.logic.java.character.CharacterSet [CharacterSet])
    (return self.characterSet))
  (defn isOverScan [self]
    (return False))
  (defn getOverScanXPercent [self]
    (return 100))
  (defn getOverScanYPercent [self]
    (return 100))
  (defn isScalable [self]
    (return self.scalable))
  (defn isAutoHide [self]
    (return False))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv NEW_LINE (. (CommonSeps.getInstance) NEW_LINE))
    (setv osBuffer (StringMaker))
    (osBuffer.append "Operating System Info: \n")
    (osBuffer.append (self.getName))
    (osBuffer.append NEW_LINE)
    (osBuffer.append (self.getArch))
    (osBuffer.append NEW_LINE)
    (osBuffer.append (self.getVersion))
    (osBuffer.append NEW_LINE)
    (osBuffer.append (. (StringUtil.getInstance) (toString (self.getCharacterSet))))
    (osBuffer.append NEW_LINE)
    (return (str osBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.java.character.CharacterSet import CharacterSet
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonSeps import CommonSeps

