CLASS zcl_delete_data_btp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_delete_data_btp IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DELETE FROM zdb_invhdr.
  DELETE FROM zdb_invitm.
  DELETE FROM zdb_mktuploadhdr.
  DELETE FROM zdb_mktuploaditm.
  ENDMETHOD.
ENDCLASS.
