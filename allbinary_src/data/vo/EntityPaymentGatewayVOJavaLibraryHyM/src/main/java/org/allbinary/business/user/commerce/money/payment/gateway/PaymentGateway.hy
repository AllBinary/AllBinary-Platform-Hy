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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
(defclass PaymentGateway [PaymentGatewayInterface]
  (defn _init_fields [self]
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "enable" (vars self))
      (setv self.enable None))
    (when (not-in "paymentMethod" (vars self))
      (setv self.paymentMethod None))
    (when (not-in "mode" (vars self))
      (setv self.mode None))
    (when (not-in "testProtocol" (vars self))
      (setv self.testProtocol None))
    (when (not-in "testServer" (vars self))
      (setv self.testServer None))
    (when (not-in "testPort" (vars self))
      (setv self.testPort None))
    (when (not-in "testPath" (vars self))
      (setv self.testPath None))
    (when (not-in "serverProtocol" (vars self))
      (setv self.serverProtocol None))
    (when (not-in "server" (vars self))
      (setv self.server None))
    (when (not-in "serverPort" (vars self))
      (setv self.serverPort None))
    (when (not-in "serverPath" (vars self))
      (setv self.serverPath None))
    (when (not-in "timeout" (vars self))
      (setv self.timeout None))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    (when (not-in "password" (vars self))
      (setv self.password None))
    (when (not-in "proxyProtocol" (vars self))
      (setv self.proxyProtocol None))
    (when (not-in "proxyServer" (vars self))
      (setv self.proxyServer None))
    (when (not-in "proxyPort" (vars self))
      (setv self.proxyPort None))
    (when (not-in "proxyPath" (vars self))
      (setv self.proxyPath None))
    (when (not-in "proxyUserName" (vars self))
      (setv self.proxyUserName None))
    (when (not-in "proxyPassword" (vars self))
      (setv self.proxyPassword None))
    (when (not-in "proxyTimeout" (vars self))
      (setv self.proxyTimeout None))
    (when (not-in "special1" (vars self))
      (setv self.special1 None))
    (when (not-in "special2" (vars self))
      (setv self.special2 None))
    (when (not-in "special3" (vars self))
      (setv self.special3 None))
    (when (not-in "special4" (vars self))
      (setv self.special4 None))
    (when (not-in "special5" (vars self))
      (setv self.special5 None))
    (when (not-in "special6" (vars self))
      (setv self.special6 None))
    (when (not-in "special7" (vars self))
      (setv self.special7 None))
    (when (not-in "special8" (vars self))
      (setv self.special8 None))
    (when (not-in "special9" (vars self))
      (setv self.special9 None))
    (when (not-in "lastModified" (vars self))
      (setv self.lastModified None))
    (when (not-in "timeEntered" (vars self))
      (setv self.timeEntered None))
    None)
  (defn __init__ [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (self.getFormData hashMap)
    None)
  (defn getFormData [self #^ HashMap hashMap]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv empty stringUtil.EMPTY_STRING)
    (setv self.storeName (hashMap.get (. (StoreFrontData.getInstance) NAME)))
    (setv self.name (hashMap.get (str PaymentGatewayData.NAME)))
    (setv self.enable (stringUtil.getNonNull (hashMap.get (. (EntryData.getInstance) ENABLE))))
    (setv self.paymentMethod (stringUtil.getNonNull (hashMap.get PaymentData.METHOD)))
    (setv self.mode (stringUtil.getNonNull (hashMap.get (str PaymentGatewayData.MODE))))
    (setv self.testProtocol (stringUtil.getNonNull (hashMap.get (str PaymentGatewayData.TESTPROTOCOL))))
    (setv self.testServer (stringUtil.getNonNull (hashMap.get (str PaymentGatewayData.TESTSERVER))))
    (setv self.testPort (stringUtil.getNonNull (hashMap.get (str PaymentGatewayData.TESTPORT))))
    (setv self.testPath (hashMap.get (str PaymentGatewayData.TESTPATH)))
    (when (is self.testPath None)
      (setv self.testPath empty))
    (setv self.serverProtocol (hashMap.get (str PaymentGatewayData.SERVERPROTOCOL)))
    (when (is self.serverProtocol None)
      (setv self.serverProtocol empty))
    (setv self.server (hashMap.get (str PaymentGatewayData.SERVER)))
    (when (is self.server None)
      (setv self.server empty))
    (setv self.serverPort (hashMap.get (str PaymentGatewayData.SERVERPORT)))
    (when (is self.serverPort None)
      (setv self.serverPort empty))
    (setv self.serverPath (hashMap.get (str PaymentGatewayData.SERVERPATH)))
    (when (is self.serverPath None)
      (setv self.serverPath empty))
    (setv self.userName (hashMap.get UserData.USERNAME))
    (when (is self.userName None)
      (setv self.userName empty))
    (setv self.password (hashMap.get UserData.PASSWORD))
    (when (is self.password None)
      (setv self.password empty))
    (setv self.timeout (hashMap.get (str PaymentGatewayData.TIMEOUT)))
    (when (is self.timeout None)
      (setv self.timeout empty))
    (setv self.proxyProtocol (hashMap.get (str PaymentGatewayData.PROXYPROTOCOL)))
    (when (is self.proxyProtocol None)
      (setv self.proxyProtocol empty))
    (setv self.proxyServer (hashMap.get (str PaymentGatewayData.PROXYSERVER)))
    (when (is self.proxyServer None)
      (setv self.proxyServer empty))
    (setv self.proxyPort (hashMap.get (str PaymentGatewayData.PROXYPORT)))
    (when (is self.proxyPort None)
      (setv self.proxyPort empty))
    (setv self.proxyPath (hashMap.get (str PaymentGatewayData.PROXYPATH)))
    (when (is self.proxyPath None)
      (setv self.proxyPath empty))
    (setv self.proxyUserName (hashMap.get (str PaymentGatewayData.PROXYUSERNAME)))
    (when (is self.proxyUserName None)
      (setv self.proxyUserName empty))
    (setv self.proxyPassword (hashMap.get (str PaymentGatewayData.PROXYPASSWORD)))
    (when (is self.proxyPassword None)
      (setv self.proxyPassword empty))
    (setv self.proxyTimeout (hashMap.get (str PaymentGatewayData.PROXYTIMEOUT)))
    (when (is self.proxyTimeout None)
      (setv self.proxyTimeout empty))
    (setv self.special1 (hashMap.get (str PaymentGatewayData.SPECIAL1)))
    (when (is self.special1 None)
      (setv self.special1 empty))
    (setv self.special2 (hashMap.get (str PaymentGatewayData.SPECIAL2)))
    (when (is self.special2 None)
      (setv self.special2 empty))
    (setv self.special3 (hashMap.get (str PaymentGatewayData.SPECIAL3)))
    (when (is self.special3 None)
      (setv self.special3 empty))
    (setv self.special4 (hashMap.get (str PaymentGatewayData.SPECIAL4)))
    (when (is self.special4 None)
      (setv self.special4 empty))
    (setv self.special5 (hashMap.get (str PaymentGatewayData.SPECIAL5)))
    (when (is self.special5 None)
      (setv self.special5 empty))
    (setv self.special6 (hashMap.get (str PaymentGatewayData.SPECIAL6)))
    (when (is self.special6 None)
      (setv self.special6 empty))
    (setv self.special7 (hashMap.get (str PaymentGatewayData.SPECIAL7)))
    (when (is self.special7 None)
      (setv self.special7 empty))
    (setv self.special8 (hashMap.get (str PaymentGatewayData.SPECIAL8)))
    (when (is self.special8 None)
      (setv self.special8 empty))
    (setv self.special9 (hashMap.get (str PaymentGatewayData.SPECIAL9)))
    (when (is self.special9 None)
      (setv self.special9 empty))
    (setv self.lastModified (hashMap.get (. (EntryData.getInstance) LASTMODIFIED)))
    (when (is self.lastModified None)
      (setv self.lastModified empty))
    (setv self.timeEntered (hashMap.get (. (EntryData.getInstance) TIMECREATED)))
    (when (is self.timeEntered None)
      (setv self.timeEntered empty))
    None)
  (defn getStoreName [self]
    (return self.storeName))
  (defn getName [self]
    (return self.name))
  (defn getEnable [self]
    (return self.enable))
  (defn getPaymentMethod [self]
    (return self.paymentMethod))
  (defn getMode [self]
    (return self.mode))
  (defn getTestProtocol [self]
    (return self.testProtocol))
  (defn getTestServer [self]
    (return self.testServer))
  (defn getTestPort [self]
    (return self.testPort))
  (defn getTestPath [self]
    (return self.testPath))
  (defn getServerProtocol [self]
    (return self.serverProtocol))
  (defn getServer [self]
    (return self.server))
  (defn getServerPort [self]
    (return self.serverPort))
  (defn getServerPath [self]
    (return self.serverPath))
  (defn getUserName [self]
    (return self.userName))
  (defn getPassword [self]
    (return self.password))
  (defn getProxyProtocol [self]
    (return self.proxyProtocol))
  (defn getProxyServer [self]
    (return self.proxyServer))
  (defn getProxyPath [self]
    (return self.proxyPath))
  (defn getProxyPort [self]
    (return self.proxyPort))
  (defn getProxyUserName [self]
    (return self.proxyUserName))
  (defn getProxyPassword [self]
    (return self.proxyPassword))
  (defn getTimeout [self]
    (return self.timeout))
  (defn getProxyTimeout [self]
    (return self.proxyTimeout))
  (defn getSpecial1 [self]
    (return self.special1))
  (defn getSpecial2 [self]
    (return self.special2))
  (defn getSpecial3 [self]
    (return self.special3))
  (defn getSpecial4 [self]
    (return self.special4))
  (defn getSpecial5 [self]
    (return self.special5))
  (defn getSpecial6 [self]
    (return self.special6))
  (defn getSpecial7 [self]
    (return self.special7))
  (defn getSpecial8 [self]
    (return self.special8))
  (defn getSpecial9 [self]
    (return self.special9))
  (defn getLastModified [self]
    (return self.lastModified))
  (defn getTimeEntered [self]
    (return self.timeEntered))
  (defn setEnable [self #^ str value]
    (setv self.enable value)
    None)
  (defn setStoreName [self #^ str value]
    (setv self.storeName value)
    None)
  (defn setName [self #^ str value]
    (setv self.name value)
    None)
  (defn setPaymentMethod [self #^ str value]
    (setv self.paymentMethod value)
    None)
  (defn setMode [self #^ str value]
    (setv self.mode value)
    None)
  (defn setTestProtocol [self #^ str value]
    (setv self.testProtocol value)
    None)
  (defn setTestServer [self #^ str value]
    (setv self.testServer value)
    None)
  (defn setTestPort [self #^ str value]
    (setv self.testPort value)
    None)
  (defn setTestPath [self #^ str value]
    (setv self.testPath value)
    None)
  (defn setServerProtocol [self #^ str value]
    (setv self.serverProtocol value)
    None)
  (defn setServer [self #^ str value]
    (setv self.server value)
    None)
  (defn setServerPort [self #^ str value]
    (setv self.serverPort value)
    None)
  (defn setServerPath [self #^ str value]
    (setv self.serverPath value)
    None)
  (defn setTimeout [self #^ str value]
    (setv self.timeout value)
    None)
  (defn setUserName [self #^ str value]
    (setv self.userName value)
    None)
  (defn setPassword [self #^ str value]
    (setv self.password value)
    None)
  (defn setProxyProtocol [self #^ str value]
    (setv self.proxyProtocol value)
    None)
  (defn setProxyServer [self #^ str value]
    (setv self.proxyServer value)
    None)
  (defn setProxyPort [self #^ str value]
    (setv self.proxyPort value)
    None)
  (defn setProxyPath [self #^ str value]
    (setv self.proxyPath value)
    None)
  (defn setProxyUserName [self #^ str value]
    (setv self.proxyUserName value)
    None)
  (defn setProxyPassword [self #^ str value]
    (setv self.proxyPassword value)
    None)
  (defn setProxyTimeout [self #^ str value]
    (setv self.proxyTimeout value)
    None)
  (defn setSpecial1 [self #^ str value]
    (setv self.special1 value)
    None)
  (defn setSpecial2 [self #^ str value]
    (setv self.special2 value)
    None)
  (defn setSpecial3 [self #^ str value]
    (setv self.special3 value)
    None)
  (defn setSpecial4 [self #^ str value]
    (setv self.special4 value)
    None)
  (defn setSpecial5 [self #^ str value]
    (setv self.special5 value)
    None)
  (defn setSpecial6 [self #^ str value]
    (setv self.special6 value)
    None)
  (defn setSpecial7 [self #^ str value]
    (setv self.special7 value)
    None)
  (defn setSpecial8 [self #^ str value]
    (setv self.special8 value)
    None)
  (defn setSpecial9 [self #^ str value]
    (setv self.special9 value)
    None)
  (defn setLastModified [self #^ str value]
    (setv self.lastModified value)
    None)
  (defn setTimeEntered [self #^ str value]
    (setv self.timeEntered value)
    None)
  (defn toHashMap_j0 [self]
    (import java.util.HashMap [HashMap])
    (return (self.toHashMap True)))
  (defn toHashMap_j1 [self #^ bool isEncrypted]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.crypt.SuperCrypt [SuperCrypt])
    (setv paymentGatewayHashMap (. (StdUtil.getInstance) (createHashMap)))
    (paymentGatewayHashMap.put (. (EntryData.getInstance) ENABLE) self.enable)
    (paymentGatewayHashMap.put (. (StoreFrontData.getInstance) NAME) self.storeName)
    (paymentGatewayHashMap.put (str PaymentGatewayData.NAME) (self.getName))
    (paymentGatewayHashMap.put PaymentData.METHOD self.paymentMethod)
    (paymentGatewayHashMap.put (str PaymentGatewayData.MODE) self.mode)
    (paymentGatewayHashMap.put (str PaymentGatewayData.TESTPROTOCOL) self.testProtocol)
    (paymentGatewayHashMap.put (str PaymentGatewayData.TESTSERVER) self.testServer)
    (paymentGatewayHashMap.put (str PaymentGatewayData.TESTPORT) self.testPort)
    (paymentGatewayHashMap.put (str PaymentGatewayData.TESTPATH) self.testPath)
    (paymentGatewayHashMap.put (str PaymentGatewayData.SERVERPROTOCOL) self.serverProtocol)
    (paymentGatewayHashMap.put (str PaymentGatewayData.SERVER) self.server)
    (paymentGatewayHashMap.put (str PaymentGatewayData.SERVERPORT) self.serverPort)
    (paymentGatewayHashMap.put (str PaymentGatewayData.SERVERPATH) self.serverPath)
    (if isEncrypted
      (do
        (setv superCrypt (SuperCrypt PaymentGatewayData.CRYPTNUM))
        (paymentGatewayHashMap.put UserData.USERNAME (superCrypt.encrypt self.userName))
        (paymentGatewayHashMap.put UserData.PASSWORD (superCrypt.encrypt self.password)))
      (do
        (paymentGatewayHashMap.put UserData.USERNAME self.userName)
        (paymentGatewayHashMap.put UserData.PASSWORD self.password)))
    (paymentGatewayHashMap.put (str PaymentGatewayData.TIMEOUT) self.timeout)
    (paymentGatewayHashMap.put (str PaymentGatewayData.PROXYPROTOCOL) self.proxyProtocol)
    (paymentGatewayHashMap.put (str PaymentGatewayData.PROXYSERVER) self.proxyServer)
    (paymentGatewayHashMap.put (str PaymentGatewayData.PROXYPORT) self.proxyPort)
    (paymentGatewayHashMap.put (str PaymentGatewayData.PROXYPATH) self.proxyPath)
    (paymentGatewayHashMap.put (str PaymentGatewayData.PROXYUSERNAME) self.proxyUserName)
    (paymentGatewayHashMap.put (str PaymentGatewayData.PROXYPASSWORD) self.proxyPassword)
    (paymentGatewayHashMap.put (str PaymentGatewayData.PROXYTIMEOUT) self.proxyTimeout)
    (if isEncrypted
      (do
        (setv superCrypt (SuperCrypt PaymentGatewayData.CRYPTNUM))
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL1) (superCrypt.encrypt self.special1))
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL2) (superCrypt.encrypt self.special2))
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL3) (superCrypt.encrypt self.special3))
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL4) (superCrypt.encrypt self.special4))
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL5) (superCrypt.encrypt self.special5))
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL6) (superCrypt.encrypt self.special6))
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL7) (superCrypt.encrypt self.special7))
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL8) (superCrypt.encrypt self.special8)))
      (do
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL1) self.special1)
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL2) self.special2)
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL3) self.special3)
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL4) self.special4)
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL5) self.special5)
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL6) self.special6)
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL7) self.special7)
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL8) self.special8)
        (paymentGatewayHashMap.put (str PaymentGatewayData.SPECIAL9) self.special9)))
    (paymentGatewayHashMap.put (. (EntryData.getInstance) LASTMODIFIED) self.lastModified)
    (return paymentGatewayHashMap))
  (defn toHashMap [self #* args]
    (setv implementation (__class__.__dict__.get (+ "toHashMap_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (toHashMap #* args))))
  (defn toVector_j0 [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (self.toVector True)))
  (defn toVector_j1 [self #^ bool isEncrypted]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.control.crypt.SuperCrypt [SuperCrypt])
    (setv updateVector (BasicArrayListD))
    (updateVector.add self.enable)
    (updateVector.add self.storeName)
    (updateVector.add (self.getName))
    (updateVector.add self.paymentMethod)
    (updateVector.add self.mode)
    (updateVector.add self.testProtocol)
    (updateVector.add self.testServer)
    (updateVector.add self.testPort)
    (updateVector.add self.testPath)
    (updateVector.add self.serverProtocol)
    (updateVector.add self.server)
    (updateVector.add self.serverPort)
    (updateVector.add self.serverPath)
    (if isEncrypted
      (do
        (setv superCrypt (SuperCrypt PaymentGatewayData.CRYPTNUM))
        (updateVector.add (superCrypt.encrypt self.userName))
        (updateVector.add (superCrypt.encrypt self.password)))
      (do
        (updateVector.add self.userName)
        (updateVector.add self.password)))
    (updateVector.add self.timeout)
    (updateVector.add self.proxyProtocol)
    (updateVector.add self.proxyServer)
    (updateVector.add self.proxyPort)
    (updateVector.add self.proxyPath)
    (updateVector.add self.proxyUserName)
    (updateVector.add self.proxyPassword)
    (updateVector.add self.proxyTimeout)
    (if isEncrypted
      (do
        (setv superCrypt (SuperCrypt PaymentGatewayData.CRYPTNUM))
        (updateVector.add (superCrypt.encrypt self.special1))
        (updateVector.add (superCrypt.encrypt self.special2))
        (updateVector.add (superCrypt.encrypt self.special3))
        (updateVector.add (superCrypt.encrypt self.special4))
        (updateVector.add (superCrypt.encrypt self.special5))
        (updateVector.add (superCrypt.encrypt self.special6))
        (updateVector.add (superCrypt.encrypt self.special7))
        (updateVector.add (superCrypt.encrypt self.special8))
        (updateVector.add (superCrypt.encrypt self.special9)))
      (do
        (updateVector.add self.special1)
        (updateVector.add self.special2)
        (updateVector.add self.special3)
        (updateVector.add self.special4)
        (updateVector.add self.special5)
        (updateVector.add self.special6)
        (updateVector.add self.special7)
        (updateVector.add self.special8)
        (updateVector.add self.special9)))
    (return updateVector))
  (defn toVector [self #* args]
    (setv implementation (__class__.__dict__.get (+ "toVector_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (toVector #* args))))
  (defn getKey [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey [PaymentGatewayPrimaryKey])
    (return (PaymentGatewayPrimaryKey (self.getStoreName) (self.getName)))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.commerce.money.payment.PaymentData import PaymentData
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.control.crypt.SuperCrypt import SuperCrypt
; from org.allbinary.logic.string.StringUtil import StringUtil

