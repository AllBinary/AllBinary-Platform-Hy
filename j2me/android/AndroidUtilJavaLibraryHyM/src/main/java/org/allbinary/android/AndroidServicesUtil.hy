; 
; AllBinary Open License Version 1 
; Copyright (c) 2019 AllBinary 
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
; package org.allbinary.android
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AndroidServicesUtil []
  (setv #^ AndroidServicesUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.resourceUtil (ResourceUtil.getInstance))
    (setv self.SERVICE_LIMIT_MAX 1000)
    (setv self.IS_SERVICE_RUNNING "isServiceRunning")
    (setv self.SERVICE_NOT_FOUND_RUNNING "Service not found Running: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AndroidServicesUtil.instance))
  (defn isServiceRunning [self #^ str name]
    (import java.util.List [List])
    (import android.app.ActivityManager [ActivityManager])
    (import android.app.ActivityManager [ActivityManager])
    (setv RunningServiceInfo ActivityManager.RunningServiceInfo)
    (import android.content.ComponentName [ComponentName])
    (import android.content.Context [Context])
    (setv activityManager (. (self.resourceUtil.getContext) (getSystemService Context.ACTIVITY_SERVICE)))
    (setv runningServicesList (activityManager.getRunningServices self.SERVICE_LIMIT_MAX))
    (setv runningServiceInfo None)
    (setv serviceComponent None)
    (setv serviceName None)
    (setv size (runningServicesList.size))
    (for [index (range 0 size)]
      (setv runningServiceInfo (runningServicesList.get index))
      (setv serviceComponent runningServiceInfo.service)
      (setv serviceName (str serviceComponent))
      (when (>= (serviceName.find name) 0)
        (return True)))
    (self.logUtil.putF (+ (if (is-not self.SERVICE_NOT_FOUND_RUNNING None) self.SERVICE_NOT_FOUND_RUNNING "null") (if (is-not name None) name "null")) self self.IS_SERVICE_RUNNING)
    (return False)))

; from java.util.List import List
; from android.app.ActivityManager import ActivityManager
; from android.app.ActivityManager.RunningServiceInfo import RunningServiceInfo
; from android.content.ComponentName import ComponentName
; from android.content.Context import Context
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _AndroidServicesUtil_instance []
  (return (AndroidServicesUtil)))

(lazy_static AndroidServicesUtil "instance" _AndroidServicesUtil_instance)

