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
; package org.allbinary.logic.communication.log
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass TestRemoteLogUtil []
  (setv #^ str PATH "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\")
  (defn __init__ [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.globals.Globals [Globals])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (. (Globals.getInstance) (init (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (getSystemClassLoader)) TestRemoteLogUtil.PATH))
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (logUtil.put commonStrings.EXCEPTION "Test" "TestClass" (Exception "Pretend Exception"))
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (TestRemoteLogUtil)
    None))

; from org.allbinary.globals.Globals import Globals
; from org.allbinary.string.CommonStrings import CommonStrings

