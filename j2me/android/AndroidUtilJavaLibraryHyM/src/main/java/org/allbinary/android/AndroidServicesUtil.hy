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
  (defn isServiceRunning [self name]
    (import java.util.List [List])
    (import android.app.ActivityManager [ActivityManager])
    (import android.app.ActivityManager.RunningServiceInfo [RunningServiceInfo])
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
    (self.logUtil.putF (+ self.SERVICE_NOT_FOUND_RUNNING name) self self.IS_SERVICE_RUNNING)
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

