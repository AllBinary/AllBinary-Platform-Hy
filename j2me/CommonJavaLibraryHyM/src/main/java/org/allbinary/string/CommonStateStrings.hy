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
; package org.allbinary.string
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CommonStateStrings []
  (setv #^ CommonStateStrings instance None)
  (defn _init_fields [self]
    (setv self.CONTEXT "Context: ")
    (setv self.FINISH "finish")
    (setv self.CREATE "onCreate")
    (setv self.START "onStart")
    (setv self.RESTART "onRestart")
    (setv self.RESUME "onResume")
    (setv self.PAUSE "onPause")
    (setv self.STOP "onStop")
    (setv self.DESTROY "onDestroy")
    (setv self.BIND "onBind")
    (setv self.ON_SAVE_INSTANCE_STATE "onSaveInstanceState")
    (setv self.ON_START_COMMAND "onStartCommand")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CommonStateStrings.instance)))

(defn _CommonStateStrings_instance []
  (return (CommonStateStrings)))

(lazy_static CommonStateStrings "instance" _CommonStateStrings_instance)

