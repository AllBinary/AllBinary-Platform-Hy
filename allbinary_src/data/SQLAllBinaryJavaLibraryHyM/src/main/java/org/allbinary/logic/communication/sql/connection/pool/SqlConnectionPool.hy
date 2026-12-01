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
; package org.allbinary.logic.communication.sql.connection.pool
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SqlConnectionPool []
  (setv #^ SqlConnectionPool instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.stdUtil (StdUtil.getInstance))
    (setv self.connectionHashMap None)
    (setv self.FIRST_NEW_CONNECTION_CREATED "First New Connection Created: ")
    (setv self.FIRST "First ")
    (setv self.NEW_CONNECTION_FOR "New Connection For ")
    (setv self.CREATED " Created")
    (setv self.NUMBER_OF_SQL_CONNECTIONS_FOR "Number Of Sql Connections for: ")
    (setv self.NUMBER_OF_SQL_CONNECTION_VECTORS "Number Of Sql Connection Vectors: ")
    (setv self.IS " is ")
    (setv self.CONNECTION_ALLREADY_CLOSED "Connection AllReady Closed")
    (setv self.METHOD_GET "get()")
    (setv self.METHOD_ADD "add()")
    None)
  (defn [staticmethod] getInstance []
    (return SqlConnectionPool.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn get [self url]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_get_unlocked") (__get__ self __class__)) url)))
    None)
  (defn _get_unlocked [self url]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (if (is self.connectionHashMap None)
      (do
        (setv self.connectionHashMap (self.stdUtil.createHashMap))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGPOOL))
          (self.logUtil.putF (+ self.FIRST_NEW_CONNECTION_CREATED url) self self.METHOD_GET))
        (return (DriverManager.getConnection url)))
      (do
        (setv connectionVector (self.connectionHashMap.get url))
        (cond
          (is connectionVector None)
            (do
              (setv connectionVector (BasicArrayListD))
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGPOOL))
                (setv stringBuffer (StringMaker))
                (stringBuffer.append self.FIRST)
                (stringBuffer.append self.NEW_CONNECTION_FOR)
                (stringBuffer.append url)
                (stringBuffer.append self.CREATED)
                (self.logUtil.putF (str stringBuffer) self self.METHOD_GET))
              (return (DriverManager.getConnection url)))
          (= (connectionVector.size) 0)
            (do
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGPOOL))
                (self.logUtil.putF (str (. (StringMaker) (append self.NEW_CONNECTION_FOR) (append url) (append self.CREATED))) self self.METHOD_GET))
              (return (DriverManager.getConnection url)))
          True
            (do
              (setv stringBuffer (StringMaker))
              (setv size (connectionVector.size))
              (for [i (range 0 size)]
                (setv sqlConnection (connectionVector.get i))
                (when (not (java_predicate sqlConnection "isClosed"))
                  (connectionVector.remove sqlConnection)
                  (self.connectionHashMap.put url connectionVector)
                  (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGPOOL))
                    (stringBuffer.delete 0 (stringBuffer.length))
                    (stringBuffer.append self.NUMBER_OF_SQL_CONNECTIONS_FOR)
                    (stringBuffer.append url)
                    (stringBuffer.append self.IS)
                    (stringBuffer.appendint (connectionVector.size))
                    (self.logUtil.putF (+ self.NUMBER_OF_SQL_CONNECTION_VECTORS (str (self.connectionHashMap.size))) self self.METHOD_GET)
                    (self.logUtil.putF (str stringBuffer) self self.METHOD_GET))
                  (return sqlConnection)))))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGPOOL))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append self.NEW_CONNECTION_FOR)
      (stringBuffer.append url)
      (stringBuffer.append self.CREATED)
      (self.logUtil.putF (str stringBuffer) self self.METHOD_GET))
    (return (DriverManager.getConnection url)))
  (defn add [self url sqlConnection]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_add_unlocked") (__get__ self __class__)) url sqlConnection)))
    None)
  (defn _add_unlocked [self url sqlConnection]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (not (java_predicate sqlConnection "isClosed"))
      (setv connectionVector None)
      (if (is self.connectionHashMap None)
        (do
          (setv self.connectionHashMap (self.stdUtil.createHashMap))
          (setv connectionVector (BasicArrayListD))
          (connectionVector.add sqlConnection))
        (do
          (setv connectionVector (self.connectionHashMap.get url))
          (when (is connectionVector None)
            (setv connectionVector (BasicArrayListD)))
          (connectionVector.add sqlConnection)
          (self.connectionHashMap.put url connectionVector)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGPOOL))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append self.NUMBER_OF_SQL_CONNECTIONS_FOR)
        (stringBuffer.append url)
        (stringBuffer.append self.IS)
        (stringBuffer.appendint (connectionVector.size))
        (self.logUtil.putF (+ self.NUMBER_OF_SQL_CONNECTION_VECTORS (str (self.connectionHashMap.size))) self self.METHOD_ADD)
        (self.logUtil.putF (str stringBuffer) self self.METHOD_ADD)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGPOOL))
      (self.logUtil.putF self.CONNECTION_ALLREADY_CLOSED self self.METHOD_ADD))
    None))

; from java.sql.Connection import Connection
; from java.sql.DriverManager import DriverManager
; from java.sql.SQLException import SQLException
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _SqlConnectionPool_instance []
  (return (SqlConnectionPool)))

(lazy_static SqlConnectionPool "instance" _SqlConnectionPool_instance)

