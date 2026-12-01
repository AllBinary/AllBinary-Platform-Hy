; 
; To change this license header, choose License Headers in Project Properties. 
; To change this template file, choose Tools | Templates 
; and open the template in the editor.  
; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InApplicationPurchaseFactory []
  (setv #^ InApplicationPurchaseFactory instance None)
  (defn [staticmethod] getInstance []
    (return InApplicationPurchaseFactory.instance))
  (defn __init__ [self]
    None)
  (defn init [self anyType stateObject]
    None)
  (defn onCreate [self anyType stateObject]
    None)
  (defn onStart [self]
    None)
  (defn onResult [self requestCode resultCode data]
    None)
  (defn onSaveState [self anyType]
    None)
  (defn onStop [self]
    None)
  (defn onDestroy [self]
    None)
  (defn purchase [self lockableFeature]
    None)
  (defn isPurchased [self lockableFeature]
    (return False))
  (defn add [self lockableFeature]
    None)
  (defn getUserName [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn isEnabled [self]
    (return False)))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _InApplicationPurchaseFactory_instance []
  (return (InApplicationPurchaseFactory)))

(lazy_static InApplicationPurchaseFactory "instance" _InApplicationPurchaseFactory_instance)

