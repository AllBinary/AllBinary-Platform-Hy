; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SqlTypeStrings []
  (setv #^ SqlTypeStrings instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.CHAR_COLUMN "VARCHAR")
    (setv self.INT_COLUMN "VARCHAR")
    (setv self.MAX_SIZE "(255)")
    (setv self.SIXTY_SIZE "(60)")
    (setv self.NOT_NULL "NOT NULL")
    (setv self.ONE_SIZE "(1)")
    (setv self.TWO_SIZE "(2)")
    (setv self.THREE_SIZE "(3)")
    (setv self.SIX_SIZE "(6)")
    (setv self.ELEVEN_SIZE "(11)")
    (setv self.TWELVE_SIZE "(12)")
    (setv self.ONE_KB_CHAR_COLUMN (str (. (StringMaker) (append (. (CommonSeps.getInstance) SPACE)) (append self.CHAR_COLUMN) (append "(1024)") (append (. (CommonSeps.getInstance) COMMA_SEP)))))
    (setv self.MAX_CHAR_COLUMN (str (. (StringMaker) (append (. (CommonSeps.getInstance) SPACE)) (append self.CHAR_COLUMN) (append self.MAX_SIZE) (append (. (CommonSeps.getInstance) COMMA_SEP)))))
    (setv self.MAX_CHAR_COLUMN_NOT_NULL (str (. (StringMaker) (append (. (CommonSeps.getInstance) SPACE)) (append self.CHAR_COLUMN) (append self.MAX_SIZE) (append (. (CommonSeps.getInstance) SPACE)) (append self.NOT_NULL) (append (. (CommonSeps.getInstance) COMMA_SEP)))))
    (setv self.SIXTY_CHAR_COLUMN_NOT_NULL (str (. (StringMaker) (append (. (CommonSeps.getInstance) SPACE)) (append self.CHAR_COLUMN) (append self.SIXTY_SIZE) (append self.NOT_NULL) (append (. (CommonSeps.getInstance) COMMA_SEP)))))
    (setv self.ONE_CHAR_COLUMN_NOT_NULL (str (. (StringMaker) (append (. (CommonSeps.getInstance) SPACE)) (append self.CHAR_COLUMN) (append self.ONE_SIZE) (append self.NOT_NULL) (append (. (CommonSeps.getInstance) COMMA_SEP)))))
    (setv self.SIX_CHAR_COLUMN_NOT_NULL (str (. (StringMaker) (append (. (CommonSeps.getInstance) SPACE)) (append self.CHAR_COLUMN) (append self.SIX_SIZE) (append self.NOT_NULL) (append (. (CommonSeps.getInstance) COMMA_SEP)))))
    (setv self.TWELVE_CHAR_COLUMN_NOT_NULL (str (. (StringMaker) (append (. (CommonSeps.getInstance) SPACE)) (append self.CHAR_COLUMN) (append self.TWELVE_SIZE) (append self.NOT_NULL) (append (. (CommonSeps.getInstance) COMMA_SEP)))))
    (setv self.TWO_INT_NOT_NULL " INT(2) NOT NULL, ")
    (setv self.THREE_INT_NOT_NULL " INT(3) NOT NULL, ")
    (setv self.FOUR_INT_NOT_NULL " INT(4) NOT NULL, ")
    (setv self.MAX_INT_NOT_NULL " INT(11) NOT NULL, ")
    (setv self.MAX_INT_UNSIGNED " INT(11) UNSIGNED, ")
    (setv self.MAX_INT_UNSIGNED_NOT_NULL " INT(11) UNSIGNED NOT NULL, ")
    (setv self.MAX_BIG_INT_NOT_NULL " BIGINT(19) NOT NULL, ")
    (setv self.MAX_BIG_INT_UNSIGNED " BIGINT(19) UNSIGNED, ")
    (setv self.MAX_BIG_INT_UNSIGNED_NOT_NULL " BIGINT(19) UNSIGNED NOT NULL, ")
    (setv self.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,")
    (setv self.LONG_BLOB " LONGBLOB, ")
    (setv self.BLOB " BLOB, ")
    (setv self.BLOB_NOT_NULL " BLOB NOT NULL, ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return SqlTypeStrings.instance)))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _SqlTypeStrings_instance []
  (return (SqlTypeStrings)))

(lazy_static SqlTypeStrings "instance" _SqlTypeStrings_instance)

