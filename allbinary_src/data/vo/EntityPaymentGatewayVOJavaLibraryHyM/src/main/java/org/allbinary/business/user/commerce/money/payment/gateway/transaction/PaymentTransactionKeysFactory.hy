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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PaymentTransactionKeysFactory []
  (setv #^ PaymentTransactionKeysFactory instance None)
  (defn _init_fields [self]
    (setv self.TRXTYPE (PaymentTransactionKeys "TRXTYPE"))
    (setv self.TENDER (PaymentTransactionKeys "TENDER"))
    (setv self.ACCT (PaymentTransactionKeys "ACCT"))
    (setv self.EXPDATE (PaymentTransactionKeys "EXPDATE"))
    (setv self.AMT (PaymentTransactionKeys "AMT"))
    (setv self.AUTHCODE (PaymentTransactionKeys "AUTHCODE"))
    (setv self.MICR (PaymentTransactionKeys "MICR"))
    (setv self.CHECKNUM (PaymentTransactionKeys "CHECKNUM"))
    (setv self.NAME (PaymentTransactionKeys "NAME"))
    (setv self.STREET (PaymentTransactionKeys "STREET"))
    (setv self.CITY (PaymentTransactionKeys "CITY"))
    (setv self.STATE (PaymentTransactionKeys "STATE"))
    (setv self.ZIP (PaymentTransactionKeys "ZIP"))
    (setv self.DL (PaymentTransactionKeys "DL"))
    (setv self.EMAIL (PaymentTransactionKeys "EMAIL"))
    (setv self.COMMENT1 (PaymentTransactionKeys "COMMENT1"))
    (setv self.COMMENT2 (PaymentTransactionKeys "COMMENT2"))
    (setv self.ORIGID (PaymentTransactionKeys "ORIGID"))
    (setv self.PONUM (PaymentTransactionKeys "PONUM"))
    (setv self.DESC (PaymentTransactionKeys "PaymentTransactionDESC"))
    (setv self.DESC1TO4 (PaymentTransactionKeys "DESC1TO4"))
    (setv self.INVNUM (PaymentTransactionKeys "INVNUM"))
    (setv self.SHIPTOZIP (PaymentTransactionKeys "SHIPTOZIP"))
    (setv self.SWIPE (PaymentTransactionKeys "SWIPE"))
    (setv self.TAXAMT (PaymentTransactionKeys "TAXAMT"))
    (setv self.COMMCARD (PaymentTransactionKeys "COMMCARD"))
    (setv self.DUTYAMT (PaymentTransactionKeys "DUTYAMT"))
    (setv self.FRIEGHTAMT (PaymentTransactionKeys "FRIEGHTAMT"))
    (setv self.ORDERDATE (PaymentTransactionKeys "ORDERDATE"))
    (setv self.TAXEXEMPT (PaymentTransactionKeys "TAXEXEMPT"))
    (setv self.COUNTRYCODE (PaymentTransactionKeys "COUNTRYCODE"))
    (setv self.CUSTCODE (PaymentTransactionKeys "CUSTCODE"))
    (setv self.CVV2 (PaymentTransactionKeys "CVV2"))
    (setv self.ABA (PaymentTransactionKeys "ABA"))
    (setv self.ACCTTYPE (PaymentTransactionKeys "ACCTTYPE"))
    (setv self.DISCOUNT (PaymentTransactionKeys "DISCOUNT"))
    (setv self.FIRSTNAME (PaymentTransactionKeys "FIRSTNAME"))
    (setv self.LASTNAME (PaymentTransactionKeys "LASNAME"))
    (setv self.SHIPFROMZIP (PaymentTransactionKeys "SHIPFROMZIP"))
    (setv self.PRENOTE (PaymentTransactionKeys "PRENOTE"))
    (setv self.CHKTYPE (PaymentTransactionKeys "CHKTYPE"))
    (setv self.DOB (PaymentTransactionKeys "DOB"))
    (setv self.PHONENUM (PaymentTransactionKeys "PHONENUM"))
    (setv self.SS (PaymentTransactionKeys "SS"))
    (setv self.COMPANYNAME (PaymentTransactionKeys "COMPANYNAME"))
    (setv self.COUNTRY (PaymentTransactionKeys "COUNTRY"))
    (setv self.FREIGHTAMT (PaymentTransactionKeys "FREIGHTAMT"))
    (setv self.SHIPTOCITY (PaymentTransactionKeys "SHIPTOCITY"))
    (setv self.SHIPTOFIRSTNAME (PaymentTransactionKeys "SHIPTOFIRSTNAME"))
    (setv self.SHIPTOLASTNAME (PaymentTransactionKeys "SHIPTOLASTNAME"))
    (setv self.SHIPTOSTATE (PaymentTransactionKeys "SHIPTOSTATE"))
    (setv self.SHIPTOSTREET (PaymentTransactionKeys "SHIPTOSTREET"))
    (setv self.SPECIAL1 (PaymentTransactionKeys "SPECIAL1"))
    (setv self.SPECIAL2 (PaymentTransactionKeys "SPECIAL2"))
    (setv self.SPECIAL3 (PaymentTransactionKeys "SPECIAL3"))
    (setv self.PARTNER (PaymentTransactionKeys "PARTNER"))
    (setv self.VENDOR (PaymentTransactionKeys "VENDOR"))
    (setv self.USER (PaymentTransactionKeys "USER"))
    (setv self.PWD (PaymentTransactionKeys "PWD"))
    (setv self.CHKNUM (PaymentTransactionKeys "CHKNUM"))
    (setv self.AVSADDR (PaymentTransactionKeys "AVSADDR"))
    (setv self.AVSZIP (PaymentTransactionKeys "AVSZIP"))
    (setv self.PNREF (PaymentTransactionKeys "PNREF"))
    (setv self.RESPMSG (PaymentTransactionKeys "RESPMSG"))
    (setv self.RESULT (PaymentTransactionKeys "RESULT"))
    (setv self.ORIGRESULT (PaymentTransactionKeys "ORIGRESULT"))
    (setv self.STATUS (PaymentTransactionKeys "STATUS"))
    (setv self.FRAUDCODE (PaymentTransactionKeys "FRAUDCODE"))
    (setv self.FRAUDMSG (PaymentTransactionKeys "FRAUDMSG"))
    (setv self.ERRCODE (PaymentTransactionKeys "ERRCODE"))
    (setv self.SCORE (PaymentTransactionKeys "SCORE"))
    (setv self.REASON1 (PaymentTransactionKeys "REASON1"))
    (setv self.REASON2 (PaymentTransactionKeys "REASON2"))
    (setv self.REASON3 (PaymentTransactionKeys "REASON3"))
    (setv self.EXCEPTION1 (PaymentTransactionKeys "EXCEPTION1"))
    (setv self.EXCEPTION2 (PaymentTransactionKeys "EXCEPTION2"))
    (setv self.EXCEPTION3 (PaymentTransactionKeys "EXCEPTION3"))
    (setv self.EXCEPTION4 (PaymentTransactionKeys "EXCEPTION4"))
    (setv self.EXCEPTION5 (PaymentTransactionKeys "EXCEPTION5"))
    (setv self.EXCEPTION6 (PaymentTransactionKeys "EXCEPTION6"))
    (setv self.EXCEPTION7 (PaymentTransactionKeys "EXCEPTION7"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PaymentTransactionKeysFactory.instance)))

(import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeys [PaymentTransactionKeys])
(defn _PaymentTransactionKeysFactory_instance []
  (return (PaymentTransactionKeysFactory)))

(lazy_static PaymentTransactionKeysFactory "instance" _PaymentTransactionKeysFactory_instance)

