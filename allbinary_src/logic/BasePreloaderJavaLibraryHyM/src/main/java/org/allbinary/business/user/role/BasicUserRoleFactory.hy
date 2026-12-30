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
; package org.allbinary.business.user.role
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicUserRoleFactory []
  (setv #^ BasicUserRoleFactory instance None)
  (defn _init_fields [self]
    (setv self.INACTIVITYTIMEOUT 360000000)
    (setv self.CUSTOMERTIMEOUT 360000000)
    (setv self.CUSTOMERMAXSESSIONTIME 360000000)
    (setv self.MAXSESSIONTIME 360000000)
    (setv self.INSTALLER (BasicUserRole "Installer" 16 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.ADMINISTRATOR (BasicUserRole "Administrator" 0 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.CUSTOMER (BasicUserRole "CustomerUser" "Customer User" 1 self.CUSTOMERTIMEOUT self.CUSTOMERMAXSESSIONTIME))
    (setv self.SUBSCRIBERCUSTOMER (BasicUserRole "SubscriberUser" "Subscriber User" 2 self.CUSTOMERTIMEOUT self.CUSTOMERMAXSESSIONTIME))
    (setv self.WHOLESALECUSTOMER (BasicUserRole "WholesaleUser" "Wholesale User" 3 self.CUSTOMERTIMEOUT self.CUSTOMERMAXSESSIONTIME))
    (setv self.STOREMANAGER (BasicUserRole "StoreManager" "Store Manager" 4 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.PRODUCTMANAGER (BasicUserRole "ProductManager" "Product Manager" 5 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.CUSTOMERMANAGER (BasicUserRole "UserManager" "User Manager" 6 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.PAYMENTMANAGER (BasicUserRole "PaymentManager" "Payment Manager" 7 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.ORDERMANAGER (BasicUserRole "OrderManager" "Order Manager" 8 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.WEBMANAGER (BasicUserRole "WebManager" "Web Manager" 9 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.REVIEWER (BasicUserRole "Reviewer" 10 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.SHIPPING (BasicUserRole "Shipping" 11 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.ADJUSTER (BasicUserRole "Adjuster" 12 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.WORKFLOWEDITOR (BasicUserRole "WorkFlowEditor" "WorkFlow Editor" 13 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.WIZARD (BasicUserRole "WizardUser" "Wizard User" 14 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    (setv self.VIEWEDITOR (BasicUserRole "ViewEditor" "View Editor" 15 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BasicUserRoleFactory.instance)))

(import org.allbinary.business.user.role.BasicUserRole [BasicUserRole])
(defn _BasicUserRoleFactory_instance []
  (return (BasicUserRoleFactory)))

(lazy_static BasicUserRoleFactory "instance" _BasicUserRoleFactory_instance)

