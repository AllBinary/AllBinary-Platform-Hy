; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SqlStrings []
  (setv #^ SqlStrings instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.CREATE_DATABASE "CREATE DATABASE ")
    (setv self.DROP_TABLE "DROP TABLE ")
    (setv self.CREATE_TABLE "CREATE TABLE ")
    (setv self.START " (")
    (setv self.SELECT "SELECT ")
    (setv self.FROM " FROM ")
    (setv self.SELECT_ALL "SELECT *")
    (setv self.WHERE " WHERE ")
    (setv self.AND " AND ")
    (setv self.UPDATE "UPDATE ")
    (setv self.SET " SET ")
    (setv self.SELECT_ALL_FROM (+ (if (is-not self.SELECT_ALL None) self.SELECT_ALL "null") (if (is-not self.FROM None) self.FROM "null")))
    (setv self.DELETE "DELETE")
    (setv self.LIKE_QUOTE " LIKE \"")
    (setv self.INSERT_INTO "INSERT INTO ")
    (setv self.VALUES " VALUES ('")
    (setv self.ORDER_BY "ORDER BY")
    (setv self.COUNT "COUNT(")
    (setv self.ASC "ASC")
    (setv self.DESC "DESC")
    (setv self.PRIMARY_KEY "PRIMARY KEY(")
    (setv self.END ") )")
    (setv self.EQUAL_QUOTE " = \"")
    (setv self.CLOSE_QUOTE (. (CommonSeps.getInstance) QUOTE))
    (setv self.EQUAL_QUOTE_NO_SPACE "=\"")
    (setv self.ESCAPE "\\")
    (setv self.DOUBLE_ESCAPE "\\\\")
    (setv self.MORE_THAN_QUOTE " > \"")
    (setv self.LESS_THAN_QUOTE " < \"")
    (setv self.SINGLE_QUOTE_COMMA_SEP "','")
    (setv self.ID "ID")
    (setv self.SQL_STATEMENT_LABEL "SQL Statement: ")
    (setv self.COLUMN_VALUE "\nColumn Value: ")
    (setv self.CREATE_RETURN " Created Successfully")
    (setv self.FIELD_VALUE "\nField Value: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return SqlStrings.instance)))

; from org.allbinary.string.CommonSeps import CommonSeps
(defn _SqlStrings_instance []
  (return (SqlStrings)))

(lazy_static SqlStrings "instance" _SqlStrings_instance)

