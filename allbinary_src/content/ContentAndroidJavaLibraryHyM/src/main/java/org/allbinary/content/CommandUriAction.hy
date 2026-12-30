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
; package org.allbinary.content
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CommandUriAction []
  (setv #^ CommandUriAction instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CommandUriAction.instance))
  (defn add [self #^ Command command #^ str url]
    (import javax.microedition.lcdui.Command [Command])
    (self.hashtable.put command url)
    None)
  (defn process [self #^ Command command]
    (import javax.microedition.lcdui.Command [Command])
    (import android.content.Intent [Intent])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv intent (self.getIntent command))
      (. (ResourceUtil.getInstance) (getContext) (startActivity intent))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.PROCESS e)))
    None)
  (defn getIntent [self #^ Command command]
    (import javax.microedition.lcdui.Command [Command])
    (import android.content.Intent [Intent])
    (import android.net.Uri [Uri])
    (setv url (self.hashtable.get command))
    (setv uri (Uri.parse url))
    (setv intent (Intent Intent.ACTION_VIEW uri))
    (return intent)))

; from javax.microedition.lcdui.Command import Command
; from android.content.Intent import Intent
; from android.net.Uri import Uri
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _CommandUriAction_instance []
  (return (CommandUriAction)))

(lazy_static CommandUriAction "instance" _CommandUriAction_instance)

