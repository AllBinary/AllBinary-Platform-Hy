; Generated Code Do Not Modify
; package org.allbinary.android
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ToastUtil []
  (setv #^ ToastUtil instance None)
  (defclass MakeToast [object]
    (defn _init_fields [self]
      (when (not-in "context" (vars self))
        (setv self.context None))
      (when (not-in "string" (vars self))
        (setv self.string None))
      (when (not-in "time" (vars self))
        (setv self.time 0))
      None)
    (defn __init__ [self context string time]
      (import android.content.Context [Context])
      (__class__._init_fields self)
      (setv self.context context)
      (setv self.string string)
      (setv self.time time)
      None)
    (defn run [self]
      (import android.widget.Toast [Toast])
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (setv logUtil (LogUtil.getInstance))
      (try
        (. (Toast.makeText self.context self.string self.time) (show))
        (except [e Exception]
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
      None))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ToastUtil.instance))
  (defn makeToast [self view context message time]
    (import android.content.Context [Context])
    (import android.view.View [View])
    (view.post (ToastUtil.MakeToast context message time))
    None))

; from android.content.Context import Context
; from android.view.View import View
; from android.widget.Toast import Toast
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ToastUtil_instance []
  (return (ToastUtil)))

(lazy_static ToastUtil "instance" _ToastUtil_instance)

