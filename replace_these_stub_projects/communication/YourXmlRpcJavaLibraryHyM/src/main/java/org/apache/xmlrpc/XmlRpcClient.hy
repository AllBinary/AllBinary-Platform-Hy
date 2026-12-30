; Generated Code Do Not Modify
; package org.apache.xmlrpc
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.apache.xmlrpc.XmlRpcHandler [XmlRpcHandler])
(defclass XmlRpcClient [XmlRpcHandler]
  (defn _init_fields [self]
    (when (not-in "url" (vars self))
      (setv self.url None))
    None)
  (defn __init__ [self #^ str url]
    (import java.net.MalformedURLException [MalformedURLException])
    (import java.net.URL [URL])
    (__class__._init_fields self)
    (setv self.url (URL url))
    None)
  (defn getURL [self]
    (import java.net.URL [URL])
    (return self.url))
  (defn setBasicAuthentication [self #^ str user #^ str password]
    None)
  (defn execute [self #^ str method #^ BasicArrayList params]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (. (NullUtil.getInstance) NULL_OBJECT)))
  (defn executeWithCrypt [self #^ str method #^ BasicArrayList params #^ CryptInterface cryptInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.init.crypt.jcehelper.CryptInterface [CryptInterface])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (. (NullUtil.getInstance) NULL_OBJECT))))

; from java.io.IOException import IOException
; from java.net.MalformedURLException import MalformedURLException
; from java.net.URL import URL
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.init.crypt.jcehelper.CryptInterface import CryptInterface
; from org.allbinary.logic.NullUtil import NullUtil

