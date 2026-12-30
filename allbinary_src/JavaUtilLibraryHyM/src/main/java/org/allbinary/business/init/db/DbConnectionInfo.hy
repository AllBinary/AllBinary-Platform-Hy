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
; package org.allbinary.business.init.db
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.business.init.db.DatabaseConnectionInfoInterface [DatabaseConnectionInfoInterface])
(defclass DbConnectionInfo [DatabaseConnectionInfoInterface]
  (defn _init_fields [self]
    (when (not-in "jdbcDriver" (vars self))
      (setv self.jdbcDriver None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    (when (not-in "password" (vars self))
      (setv self.password None))
    (when (not-in "schema" (vars self))
      (setv self.schema None))
    (when (not-in "server" (vars self))
      (setv self.server None))
    (when (not-in "port" (vars self))
      (setv self.port None))
    (when (not-in "url" (vars self))
      (setv self.url None))
    (when (not-in "host" (vars self))
      (setv self.host None))
    (setv self.SCHEMA_SEP "://")
    (setv self.USER_NAME_KEY "?user=")
    (setv self.PASSWORD_KEY "&password=")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn updateUrl [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.updateHost)
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (self.getHost))
    (stringBuffer.append (self.getName))
    (stringBuffer.append (self.getUserNameKey))
    (stringBuffer.append (self.getUserName))
    (stringBuffer.append (self.getPasswordKey))
    (stringBuffer.append (self.getPassword))
    (setv self.url (str stringBuffer))
    None)
  (defn getUrl [self]
    (return self.url))
  (defn getJdbcDriver [self]
    (return self.jdbcDriver))
  (defn getName [self]
    (return self.name))
  (defn getUserName [self]
    (return self.userName))
  (defn getPassword [self]
    (return self.password))
  (defn updateHost [self]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (self.getSchema))
    (stringBuffer.append self.SCHEMA_SEP)
    (stringBuffer.append (self.getServer))
    (when (and (is-not (self.getPort) None) (> (len (self.getPort)) 1))
      (stringBuffer.append (. (CommonSeps.getInstance) COLON))
      (stringBuffer.append (self.getPort)))
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (setv self.host (str stringBuffer))
    None)
  (defn getHost [self]
    (return self.host))
  (defn getSchema [self]
    (return self.schema))
  (defn getServer [self]
    (return self.server))
  (defn getPort [self]
    (return self.port))
  (defn setJdbcDriver [self #^ str value]
    (setv self.jdbcDriver value)
    None)
  (defn setName [self #^ str value]
    (setv self.name value)
    (self.updateUrl)
    None)
  (defn setUserName [self #^ str value]
    (setv self.userName value)
    (self.updateUrl)
    None)
  (defn setPassword [self #^ str value]
    (setv self.password value)
    (self.updateUrl)
    None)
  (defn setSchema [self #^ str value]
    (setv self.schema value)
    (self.updateUrl)
    None)
  (defn setServer [self #^ str value]
    (setv self.server value)
    (self.updateUrl)
    None)
  (defn setPort [self #^ str value]
    (setv self.port value)
    (self.updateUrl)
    None)
  (defn getUserNameKey [self]
    (return self.USER_NAME_KEY))
  (defn getPasswordKey [self]
    (return self.PASSWORD_KEY)))

; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

