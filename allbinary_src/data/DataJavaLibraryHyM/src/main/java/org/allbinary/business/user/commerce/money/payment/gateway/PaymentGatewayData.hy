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
; package org.allbinary.business.user.commerce.money.payment.gateway
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PaymentGatewayData []
  (setv #^ int CRYPTNUM 5)
  (setv #^ PaymentGatewayData ID None)
  (setv #^ PaymentGatewayData NAME None)
  (setv #^ PaymentGatewayData VALUE None)
  (setv #^ PaymentGatewayData PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE None)
  (setv #^ PaymentGatewayData PAYMENTPROCESSORINTERFACEFACTORYINTERFACE None)
  (setv #^ PaymentGatewayData MODE None)
  (setv #^ PaymentGatewayData SERVERPROTOCOL None)
  (setv #^ PaymentGatewayData SERVER None)
  (setv #^ PaymentGatewayData SERVERPORT None)
  (setv #^ PaymentGatewayData SERVERPATH None)
  (setv #^ PaymentGatewayData TESTPROTOCOL None)
  (setv #^ PaymentGatewayData TESTSERVER None)
  (setv #^ PaymentGatewayData TESTPORT None)
  (setv #^ PaymentGatewayData TESTPATH None)
  (setv #^ PaymentGatewayData TIMEOUT None)
  (setv #^ PaymentGatewayData PROXYPROTOCOL None)
  (setv #^ PaymentGatewayData PROXYSERVER None)
  (setv #^ PaymentGatewayData PROXYPATH None)
  (setv #^ PaymentGatewayData PROXYUSERNAME None)
  (setv #^ PaymentGatewayData PROXYPASSWORD None)
  (setv #^ PaymentGatewayData PROXYPORT None)
  (setv #^ PaymentGatewayData PROXYTIMEOUT None)
  (setv #^ PaymentGatewayData SPECIAL1 None)
  (setv #^ PaymentGatewayData SPECIAL2 None)
  (setv #^ PaymentGatewayData SPECIAL3 None)
  (setv #^ PaymentGatewayData SPECIAL4 None)
  (setv #^ PaymentGatewayData SPECIAL5 None)
  (setv #^ PaymentGatewayData SPECIAL6 None)
  (setv #^ PaymentGatewayData SPECIAL7 None)
  (setv #^ PaymentGatewayData SPECIAL8 None)
  (setv #^ PaymentGatewayData SPECIAL9 None)
  (defn _init_fields [self]
    (when (not-in "key" (vars self))
      (setv self.key None))
    None)
  (defn __init__ [self #^ str value]
    (__class__._init_fields self)
    (setv self.key value)
    None)
  (defn toString [self]
    (return self.key))
  (defn __str__ [self]
    (return (self.toString))))

(defn _PaymentGatewayData_ID []
  (return (PaymentGatewayData "PAYMENTGATEWAY_ID")))

(lazy_static PaymentGatewayData "ID" _PaymentGatewayData_ID)
(defn _PaymentGatewayData_NAME []
  (return (PaymentGatewayData "PAYMENTGATEWAY_NAME")))

(lazy_static PaymentGatewayData "NAME" _PaymentGatewayData_NAME)
(defn _PaymentGatewayData_VALUE []
  (return (PaymentGatewayData "PAYMENTGATEWAY_VALUE")))

(lazy_static PaymentGatewayData "VALUE" _PaymentGatewayData_VALUE)
(defn _PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE []
  (return (PaymentGatewayData "PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE")))

(lazy_static PaymentGatewayData "PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE" _PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE)
(defn _PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE []
  (return (PaymentGatewayData "PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE")))

(lazy_static PaymentGatewayData "PAYMENTPROCESSORINTERFACEFACTORYINTERFACE" _PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE)
(defn _PaymentGatewayData_MODE []
  (return (PaymentGatewayData "MODE")))

(lazy_static PaymentGatewayData "MODE" _PaymentGatewayData_MODE)
(defn _PaymentGatewayData_SERVERPROTOCOL []
  (return (PaymentGatewayData "SERVERPROTOCOL")))

(lazy_static PaymentGatewayData "SERVERPROTOCOL" _PaymentGatewayData_SERVERPROTOCOL)
(defn _PaymentGatewayData_SERVER []
  (return (PaymentGatewayData "SERVER")))

(lazy_static PaymentGatewayData "SERVER" _PaymentGatewayData_SERVER)
(defn _PaymentGatewayData_SERVERPORT []
  (return (PaymentGatewayData "SERVERPORT")))

(lazy_static PaymentGatewayData "SERVERPORT" _PaymentGatewayData_SERVERPORT)
(defn _PaymentGatewayData_SERVERPATH []
  (return (PaymentGatewayData "SERVERPATH")))

(lazy_static PaymentGatewayData "SERVERPATH" _PaymentGatewayData_SERVERPATH)
(defn _PaymentGatewayData_TESTPROTOCOL []
  (return (PaymentGatewayData "TESTSERVERPROTOCOL")))

(lazy_static PaymentGatewayData "TESTPROTOCOL" _PaymentGatewayData_TESTPROTOCOL)
(defn _PaymentGatewayData_TESTSERVER []
  (return (PaymentGatewayData "TESTSERVER")))

(lazy_static PaymentGatewayData "TESTSERVER" _PaymentGatewayData_TESTSERVER)
(defn _PaymentGatewayData_TESTPORT []
  (return (PaymentGatewayData "TESTPORT")))

(lazy_static PaymentGatewayData "TESTPORT" _PaymentGatewayData_TESTPORT)
(defn _PaymentGatewayData_TESTPATH []
  (return (PaymentGatewayData "TESTSERVERPATH")))

(lazy_static PaymentGatewayData "TESTPATH" _PaymentGatewayData_TESTPATH)
(defn _PaymentGatewayData_TIMEOUT []
  (return (PaymentGatewayData "TIMEOUT")))

(lazy_static PaymentGatewayData "TIMEOUT" _PaymentGatewayData_TIMEOUT)
(defn _PaymentGatewayData_PROXYPROTOCOL []
  (return (PaymentGatewayData "PROXYPROTOCOL")))

(lazy_static PaymentGatewayData "PROXYPROTOCOL" _PaymentGatewayData_PROXYPROTOCOL)
(defn _PaymentGatewayData_PROXYSERVER []
  (return (PaymentGatewayData "PROXYSERVER")))

(lazy_static PaymentGatewayData "PROXYSERVER" _PaymentGatewayData_PROXYSERVER)
(defn _PaymentGatewayData_PROXYPATH []
  (return (PaymentGatewayData "PROXYPATH")))

(lazy_static PaymentGatewayData "PROXYPATH" _PaymentGatewayData_PROXYPATH)
(defn _PaymentGatewayData_PROXYUSERNAME []
  (return (PaymentGatewayData "PROXYUSERNAME")))

(lazy_static PaymentGatewayData "PROXYUSERNAME" _PaymentGatewayData_PROXYUSERNAME)
(defn _PaymentGatewayData_PROXYPASSWORD []
  (return (PaymentGatewayData "PROXYPASSWORD")))

(lazy_static PaymentGatewayData "PROXYPASSWORD" _PaymentGatewayData_PROXYPASSWORD)
(defn _PaymentGatewayData_PROXYPORT []
  (return (PaymentGatewayData "PROXYPORT")))

(lazy_static PaymentGatewayData "PROXYPORT" _PaymentGatewayData_PROXYPORT)
(defn _PaymentGatewayData_PROXYTIMEOUT []
  (return (PaymentGatewayData "PROXYTIMEOUT")))

(lazy_static PaymentGatewayData "PROXYTIMEOUT" _PaymentGatewayData_PROXYTIMEOUT)
(defn _PaymentGatewayData_SPECIAL1 []
  (return (PaymentGatewayData "SPECIAL1")))

(lazy_static PaymentGatewayData "SPECIAL1" _PaymentGatewayData_SPECIAL1)
(defn _PaymentGatewayData_SPECIAL2 []
  (return (PaymentGatewayData "SPECIAL2")))

(lazy_static PaymentGatewayData "SPECIAL2" _PaymentGatewayData_SPECIAL2)
(defn _PaymentGatewayData_SPECIAL3 []
  (return (PaymentGatewayData "SPECIAL3")))

(lazy_static PaymentGatewayData "SPECIAL3" _PaymentGatewayData_SPECIAL3)
(defn _PaymentGatewayData_SPECIAL4 []
  (return (PaymentGatewayData "SPECIAL4")))

(lazy_static PaymentGatewayData "SPECIAL4" _PaymentGatewayData_SPECIAL4)
(defn _PaymentGatewayData_SPECIAL5 []
  (return (PaymentGatewayData "SPECIAL5")))

(lazy_static PaymentGatewayData "SPECIAL5" _PaymentGatewayData_SPECIAL5)
(defn _PaymentGatewayData_SPECIAL6 []
  (return (PaymentGatewayData "SPECIAL6")))

(lazy_static PaymentGatewayData "SPECIAL6" _PaymentGatewayData_SPECIAL6)
(defn _PaymentGatewayData_SPECIAL7 []
  (return (PaymentGatewayData "SPECIAL7")))

(lazy_static PaymentGatewayData "SPECIAL7" _PaymentGatewayData_SPECIAL7)
(defn _PaymentGatewayData_SPECIAL8 []
  (return (PaymentGatewayData "SPECIAL8")))

(lazy_static PaymentGatewayData "SPECIAL8" _PaymentGatewayData_SPECIAL8)
(defn _PaymentGatewayData_SPECIAL9 []
  (return (PaymentGatewayData "SPECIAL9")))

(lazy_static PaymentGatewayData "SPECIAL9" _PaymentGatewayData_SPECIAL9)

