; Generated Code Do Not Modify
; package org.apache.xmlrpc
(import __future__ [annotations])
(import org.apache.xmlrpc.XmlRpcHandler [XmlRpcHandler])
(defclass XmlRpcClient [XmlRpcHandler]
  (defn _init_fields [self]
    (when (not-in "url" (vars self))
      (setv self.url None))
    None)
  (defn __init__ [self url]
    (import java.net.URL [URL])
    (__class__._init_fields self)
    (setv self.url (URL url))
    None)
  (defn getURL [self]
    (import java.net.URL [URL])
    (return self.url))
  (defn setBasicAuthentication [self user password]
    None)
  (defn execute [self method params]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (. (NullUtil.getInstance) NULL_OBJECT)))
  (defn executeWithCrypt [self method params cryptInterface]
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

