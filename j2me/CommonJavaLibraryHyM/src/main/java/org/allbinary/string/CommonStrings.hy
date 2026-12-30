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
(defclass CommonStrings []
  (setv #^ CommonStrings instance None)
  (defn _init_fields [self]
    (setv self.EMPTY "Empty")
    (setv self.CREATE_IMAGE "createImage")
    (setv self.PLEASE_WAIT "Please Wait")
    (setv self.PLEASE_WAIT_FOR_SERVER "Please Wait Getting Data From Server...")
    (setv self.PERIODS "...")
    (setv self.LOADING "Loading...")
    (setv self.CONSTRUCTOR "Constructor")
    (setv self.START "Start")
    (setv self.END "End")
    (setv self.EXCEPTION "Exception")
    (setv self.EXCEPTION_LABEL "Exception: ")
    (setv self.CLEANUP "cleanup")
    (setv self.INIT "init")
    (setv self.CLOSE "close")
    (setv self.UP "up")
    (setv self.DOWN "down")
    (setv self.LEFT "left")
    (setv self.RIGHT "right")
    (setv self.DIRECTION_NAME [self.DOWN self.LEFT self.RIGHT self.UP])
    (setv self.CREATE "Create")
    (setv self.REMOVE "Remove")
    (setv self.UPDATE "Update")
    (setv self.DELETE "Delete")
    (setv self.delete "delete")
    (setv self.LOAD "load")
    (setv self.SAVE "save")
    (setv self.ADD "Add")
    (setv self.DROP "Drop")
    (setv self.INSERT "Insert")
    (setv self.VISIT "visit")
    (setv self.START_METHOD_NAME self.START)
    (setv self.END_METHOD_NAME "end")
    (setv self.GET "get")
    (setv self.PROCESS "process")
    (setv self.GET_INSTANCE "getInstance")
    (setv self.GET_LIST "getList")
    (setv self.RUN "run")
    (setv self.START_RUNNABLE "Start Runnable")
    (setv self.RUNNING "Running")
    (setv self.END_RUNNABLE "End Runnable")
    (setv self.DISABLE "disable")
    (setv self.ENABLE "enable")
    (setv self.SUCCESS "Command Success")
    (setv self.FAILURE "Command Failed")
    (setv self.NOT_IMPLEMENTED "Not Implemented")
    (setv self.UNKNOWN "Unknown")
    (setv self.ON_EVENT "onEvent")
    (setv self.IS_VALID "isValid")
    (setv self.TOSTRING "toString")
    (setv self.ADD_LISTENER "addListener")
    (setv self.REMOVE_LISTENER "removeListener")
    (setv self.SIZE "size")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return CommonStrings.instance)))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsProperty import JsProperty
(defn _CommonStrings_instance []
  (return (CommonStrings)))

(lazy_static CommonStrings "instance" _CommonStrings_instance)

