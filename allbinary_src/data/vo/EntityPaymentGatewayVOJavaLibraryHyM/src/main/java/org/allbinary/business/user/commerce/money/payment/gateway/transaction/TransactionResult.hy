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
; package org.allbinary.business.user.commerce.money.payment.gateway.transaction
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface [TransactionResultInterface])
(defclass TransactionResult [TransactionResultInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "keyValuePairs" (vars self))
      (setv self.keyValuePairs None))
    (when (not-in "result" (vars self))
      (setv self.result None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (isinstance (get args 0) str)))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor1_1 [self #^ str result]
    (import org.allbinary.logic.string.tokens.Tokenizer [Tokenizer])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (try
      (setv self.result result)
      (setv tokenizer (Tokenizer (. (CommonSeps.getInstance) AMPERSAND)))
      (setv tokens (tokenizer.getTokensFromString result (BasicArrayListD)))
      (setv tokenizer2 (Tokenizer (. (CommonSeps.getInstance) EQUALS)))
      (setv hashtable (tokenizer2.getTokens tokens))
      (self.keyValuePairs.putAll hashtable)
      (except [e Exception]
        (setv exceptionMessage "TransactionResult Constructor Failed")
        (self.logUtil.putF exceptionMessage self self.commonStrings.CONSTRUCTOR)))
    None)
  (defn _constructor1_2 [self #^ HashMap keyValuePairs]
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (setv keyValuePairs keyValuePairs)
    (setv self.result "Needs to have the hashmap converted to string for other constructor")
    None)
  (defn toString [self]
    (return self.result))
  (defn __str__ [self]
    (return (self.toString)))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.keyValuePairs))
  (defn getAllPossibleKeys [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv paymentTransactionKeysFactory (PaymentTransactionKeysFactory.getInstance))
    (setv verisignResponseKeys (BasicArrayListD))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.RESULT))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.PNREF))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.RESPMSG))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.AUTHCODE))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.AVSADDR))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.AVSZIP))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.ORIGRESULT))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.STATUS))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.FRAUDCODE))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.FRAUDMSG))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.ERRCODE))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.SCORE))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.REASON1))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.REASON2))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.REASON3))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.EXCEPTION1))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.EXCEPTION2))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.EXCEPTION3))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.EXCEPTION4))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.EXCEPTION5))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.EXCEPTION6))
    (verisignResponseKeys.add (str paymentTransactionKeysFactory.EXCEPTION7))
    (return verisignResponseKeys))
  (defn getValues [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv keyVector (self.getAllPossibleKeys))
    (setv valueVector (BasicArrayListD))
    (setv size (keyVector.size))
    (for [i (range 0 size)]
      (setv key (keyVector.get i))
      (if (self.keyValuePairs.containsKey key)
        (valueVector.add (self.keyValuePairs.get key))
        (do
          (setv stringUtil (StringUtil.getInstance))
          (valueVector.add stringUtil.EMPTY_STRING))))
    (return valueVector))
  (defn getPnRef [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) PNREF)))))
  (defn getRespMsg [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) RESPMSG)))))
  (defn getResult [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) RESULT)))))
  (defn getScore [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) SCORE)))))
  (defn getStatus [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) STATUS)))))
  (defn getFraudCode [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) FRAUDCODE)))))
  (defn getFraudMsg [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) FRAUDMSG)))))
  (defn getOrigResult [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) ORIGRESULT)))))
  (defn getAvsAddr [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) AVSADDR)))))
  (defn getAvsZip [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) AVSZIP)))))
  (defn getErrCode [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) ERRCODE)))))
  (defn getException1 [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) EXCEPTION1)))))
  (defn getException2 [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) EXCEPTION2)))))
  (defn getException3 [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) EXCEPTION3)))))
  (defn getException4 [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) EXCEPTION4)))))
  (defn getException5 [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) EXCEPTION5)))))
  (defn getException6 [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) EXCEPTION6)))))
  (defn getException7 [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) EXCEPTION7)))))
  (defn getReason1 [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) REASON1)))))
  (defn getReason2 [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) REASON2)))))
  (defn getReason3 [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory [PaymentTransactionKeysFactory])
    (return (self.keyValuePairs.get (str (. (PaymentTransactionKeysFactory.getInstance) REASON3))))))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.tokens.Tokenizer import Tokenizer
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

