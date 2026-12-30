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
; package org.allbinary.data.generator
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.data.generator.UniqueIdGenerator [UniqueIdGenerator])
(defclass [java_inherited_overloads] PaymentGatewayIdGenerator [UniqueIdGenerator]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "IDFILE" None))
    None)
  (defn _init_fields [self]
    (setv self.IDFILE "paymentgatewayId")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.data.generator.UniqueIdGenerator [UniqueIdGenerator])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (URLGLOBALS.getMainPath))
    (stringBuffer.append (. (PATH_GLOBALS.getInstance) INIT_PATH))
    (stringBuffer.append self.IDFILE)
    (stringBuffer.append UniqueIdGenerator.EXT)
    (java_super_call (super) "setFile" (str stringBuffer) self.IDFILE)
    None))

; from org.allbinary.globals.PATH_GLOBALS import PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.string.StringMaker import StringMaker

