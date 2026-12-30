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
; package org.allbinary.business.installer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InitializerData []
  (setv #^ InitializerData instance None)
  (defn _init_fields [self]
    (setv self.DBUSER "DBUSER")
    (setv self.DBPASSWORD "DBPASSWORD")
    (setv self.ADMINJDBCDRIVER "ADMIN_JDBCDRIVER")
    (setv self.ADMINSCHEMA "ADMINSCHEMA")
    (setv self.ADMINSERVER "ADMINSERVER")
    (setv self.ADMINPORT "ADMINPORT")
    (setv self.CUSTOMERJDBCDRIVER "CUSTOMER_JDBCDRIVER")
    (setv self.CUSTOMERNAME "CUSTOMERNAME")
    (setv self.CUSTOMERUSERNAME "CUSTOMERUSERNAME")
    (setv self.CUSTOMERPASSWORD "CUSTOMERPASSWORD")
    (setv self.CUSTOMERSCHEMA "CUSTOMERSCHEMA")
    (setv self.CUSTOMERSERVER "CUSTOMERSERVER")
    (setv self.CUSTOMERPORT "CUSTOMERPORT")
    (setv self.HISTORYJDBCDRIVER "HISTORY_JDBCDRIVER")
    (setv self.HISTORYNAME "HISTORYNAME")
    (setv self.HISTORYUSERNAME "HISTORYUSERNAME")
    (setv self.HISTORYPASSWORD "HISTORYPASSWORD")
    (setv self.HISTORYSCHEMA "HISTORYSCHEMA")
    (setv self.HISTORYSERVER "HISTORYSERVER")
    (setv self.HISTORYPORT "HISTORYPORT")
    (setv self.LOGJDBCDRIVER "LOG_JDBCDRIVER")
    (setv self.LOGNAME "LOGNAME")
    (setv self.LOGUSERNAME "LOGUSERNAME")
    (setv self.LOGPASSWORD "LOGPASSWORD")
    (setv self.LOGSCHEMA "LOGSCHEMA")
    (setv self.LOGSERVER "LOGSERVER")
    (setv self.LOGPORT "LOGPORT")
    (setv self.INVENTORYJDBCDRIVER "INVENTORY_JDBCDRIVER")
    (setv self.INVENTORYNAME "INVENTORYNAME")
    (setv self.INVENTORYUSERNAME "INVENTORYUSERNAME")
    (setv self.INVENTORYPASSWORD "INVENTORYPASSWORD")
    (setv self.INVENTORYSCHEMA "INVENTORYSCHEMA")
    (setv self.INVENTORYSERVER "INVENTORYSERVER")
    (setv self.INVENTORYPORT "INVENTORYPORT")
    (setv self.STATICPAGESJDBCDRIVER "STATICPAGES_JDBCDRIVER")
    (setv self.STATICPAGESNAME "STATICPAGESNAME")
    (setv self.STATICPAGESUSERNAME "STATICPAGESUSERNAME")
    (setv self.STATICPAGESPASSWORD "STATICPAGESPASSWORD")
    (setv self.STATICPAGESSCHEMA "STATICPAGESSCHEMA")
    (setv self.STATICPAGESSERVER "STATICPAGESSERVER")
    (setv self.STATICPAGESPORT "STATICPAGESPORT")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return InitializerData.instance))
  (defn getJdbcDriverSolutionInfo [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
    (stringBuffer.append "1. A JDBC driver you specified is not in your classpath.<br/>")
    (stringBuffer.append "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
    (stringBuffer.append "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
    (stringBuffer.append "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
    (stringBuffer.append "2. The JDBC driver you specified does not exit.<br/>")
    (stringBuffer.append "Solution: Get a JDBC driver. <br/>")
    (stringBuffer.append "3. The JDBC driver you specified is not valid.<br/>")
    (stringBuffer.append "Solution: Use a valid JDBC driver.<p/>")
    (return (str stringBuffer))))

; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _InitializerData_instance []
  (return (InitializerData)))

(lazy_static InitializerData "instance" _InitializerData_instance)

