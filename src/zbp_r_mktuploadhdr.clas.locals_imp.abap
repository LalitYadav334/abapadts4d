CLASS lhc_ZR_MKTUPLOADHDR DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zr_mktuploadhdr RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zr_mktuploadhdr RESULT result.

    METHODS uploadExcel FOR MODIFY
      IMPORTING keys FOR ACTION zr_mktuploadhdr~uploadExcel.
    METHODS clearStaging FOR MODIFY
      IMPORTING keys FOR ACTION zr_mktuploadhdr~clearStaging RESULT result.

    METHODS processRecords FOR MODIFY
      IMPORTING keys FOR ACTION zr_mktuploadhdr~processRecords RESULT result.

ENDCLASS.

CLASS lhc_ZR_MKTUPLOADHDR IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD uploadExcel.
    TYPES: BEGIN OF lty_excel,
             "header fields
             dbaction                      TYPE zr_mktuploadhdr-Dbaction,
             pracontract                   TYPE zr_mktuploadhdr-Pracontract,
             measurementpoint              TYPE zr_mktuploadhdr-Measurementpoint,
             well                          TYPE zr_mktuploadhdr-Well,
             wellcompletion                TYPE zr_mktuploadhdr-Wellcompletion,
             pramaterial                   TYPE zr_mktuploadhdr-Pramaterial,
             effectivefromdate             TYPE zr_mktuploadhdr-Effectivefromdate,
             effectivetodate               TYPE zr_mktuploadhdr-Effectivetodate,
*             contractmarketingcostcontrol  TYPE zr_mktuploadhdr-Contractmarketingcostcontrol,
             "Item fields
*             pracontractitem               TYPE ze_mktuploaditm-Pracontract,
             dbactionitem                  TYPE zr_mktuploadhdr-Dbaction,
             marketingtype                 TYPE ze_mktuploaditm-Marketingtype,
             deductionreimbursementtype    TYPE ze_mktuploaditm-Deductionreimbursementtype,
             deductionreimbursementpercent TYPE ze_mktuploaditm-Deductionreimbursementpercent,
             pravolumebasiscode            TYPE ze_mktuploaditm-Pravolumebasiscode,
             deductionreimbursementrateamt TYPE ze_mktuploaditm-Deductionreimbursementrateamt,
             currency                      TYPE ze_mktuploaditm-Currency,
             praddctdfixedamount           TYPE ze_mktuploaditm-Praddctdfixedamount,
             amountisrecoupedflag          TYPE ze_mktuploaditm-Amountisrecoupedflag,
             methodtablecode               TYPE ze_mktuploaditm-Methodtablecode,
             companycode                   TYPE ze_mktuploaditm-Companycode,
             creditplantventure            TYPE ze_mktuploaditm-Creditplantventure,
             creditplantdivisionofinterest TYPE ze_mktuploaditm-Creditplantdivisionofinterest,
           END OF lty_excel,

           BEGIN OF lty_item,
***************************************************************
             enduser                       TYPE zr_mktuploadhdr-Enduser,
             fileid                        TYPE zr_mktuploadhdr-Fileid,
***************************************************************
             pracontractitem               TYPE zr_mktuploadhdr-Pracontract,
             dbactionitem                  TYPE zr_mktuploadhdr-Dbaction,
             marketingtype                 TYPE ze_mktuploaditm-Marketingtype,
             deductionreimbursementtype    TYPE ze_mktuploaditm-Deductionreimbursementtype,
             deductionreimbursementpercent TYPE ze_mktuploaditm-Deductionreimbursementpercent,
             pravolumebasiscode            TYPE ze_mktuploaditm-Pravolumebasiscode,
             deductionreimbursementrateamt TYPE ze_mktuploaditm-Deductionreimbursementrateamt,
             currency                      TYPE ze_mktuploaditm-Currency,
             praddctdfixedamount           TYPE ze_mktuploaditm-Praddctdfixedamount,
             amountisrecoupedflag          TYPE ze_mktuploaditm-Amountisrecoupedflag,
             methodtablecode               TYPE ze_mktuploaditm-Methodtablecode,
             companycode                   TYPE ze_mktuploaditm-Companycode,
             creditplantventure            TYPE ze_mktuploaditm-Creditplantventure,
             creditplantdivisionofinterest TYPE ze_mktuploaditm-Creditplantdivisionofinterest,
           END OF lty_item,

           ltty_item TYPE lty_item,

           BEGIN OF lty_deep,
*********************************************************************************************
             enduser           TYPE zr_mktuploadhdr-Enduser,
             fileid            TYPE zr_mktuploadhdr-Fileid,
*********************************************************************************************
             dbaction          TYPE zr_mktuploadhdr-Dbaction,
             pracontract       TYPE zr_mktuploadhdr-Pracontract,
             measurementpoint  TYPE zr_mktuploadhdr-Measurementpoint,
             well              TYPE zr_mktuploadhdr-Well,
             wellcompletion    TYPE zr_mktuploadhdr-Wellcompletion,
             pramaterial       TYPE zr_mktuploadhdr-Pramaterial,
             effectivefromdate TYPE zr_mktuploadhdr-Effectivefromdate,
             effectivetodate   TYPE zr_mktuploadhdr-Effectivetodate,
             itemdetails       TYPE TABLE OF ltty_item WITH DEFAULT KEY,
           END OF lty_deep.

    DATA: lt_excel_data    TYPE STANDARD TABLE OF lty_excel,
          lt_excel_data_1  TYPE STANDARD TABLE OF lty_excel,
          lt_excel_create  TYPE TABLE FOR CREATE zr_mktuploadhdr,
          lt_deep          TYPE STANDARD TABLE OF lty_deep,
          lt_item          TYPE TABLE FOR CREATE zr_mktuploadhdr\_item,
          ls_deep          TYPE lty_deep,
          ls_excel         TYPE lty_excel,
*          lt_item          TYPE STANDARD TABLE OF lty_item,
          ls_item          TYPE lty_item,
          lv_createdat     TYPE abp_creation_tstmpl,
          lv_excel_content TYPE xstring.

    lv_excel_content = VALUE #( keys[ 1 ]-%param-_filestream-FileStream OPTIONAL ).
    DATA(lo_document) = xco_cp_xlsx=>document->for_file_content( lv_excel_content )->read_access( ).
    DATA(lo_worksheet) = lo_document->get_workbook( )->worksheet->at_position( iv_position = 1 ).
    "Build Pattern to read header & item data
    DATA(lo_selection_header) = xco_cp_xlsx_selection=>pattern_builder->simple_from_to(
    )->from_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'A' )
    )->to_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'V' )
    )->from_row( xco_cp_xlsx=>coordinate->for_numeric_value( 3 )
    )->get_pattern( ).

    lo_worksheet->select( lo_selection_header )->row_stream(
    )->operation->write_to( REF #( lt_excel_data )
    )->set_value_transformation( xco_cp_xlsx_read_access=>value_transformation->string_value
    )->execute( ).

    lt_excel_create = CORRESPONDING #( lt_excel_data ).
    lt_excel_data_1 = lt_excel_data.

****************************************************************

    SORT lt_excel_data_1 BY pracontract.
    LOOP AT lt_excel_data_1 INTO DATA(ls_excel_data_1) GROUP BY ( "dbaction         = ls_excel_data_1-dbaction
                                                                  pracontract      = ls_excel_data_1-pracontract
*                                                                  measurementpoint = ls_excel_data_1-measurementpoint
                                                                )
                                                                ASSIGNING FIELD-SYMBOL(<fs_excel_group>).
* CLEAR: ls_deep.
* ls_deep-dbaction          = ls_excel_data_1-dbaction.
* ls_deep-pracontract       = ls_excel_data_1-pracontract.
* ls_deep-measurementpoint  = ls_excel_data_1-measurementpoint.
* ls_deep-well              = ls_excel_Data_1-well.
* ls_deep-wellcompletion    = ls_excel_data_1-wellcompletion.
* ls_deep-pramaterial       = ls_excel_data_1-pramaterial.
* ls_deep-effectivefromdate = ls_excel_data_1-effectivefromdate.
* ls_deep-effectivetodate   = ls_excel_data_1-effectivetodate.

      LOOP AT GROUP <fs_excel_group> ASSIGNING FIELD-SYMBOL(<fs_group>).
        CLEAR: ls_item.
        DATA(lv_enduser) = cl_abap_context_info=>get_user_technical_name( ).
        TRY.
            DATA(lv_uuid) = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
        ENDTRY.
        DATA(lv_hdr_cid) = |h_| & |{ lv_uuid }|.
        DATA(lv_itm_cid) = |i_| & |{ lv_uuid }|.
        DATA(lv_fileid)  = lv_uuid. "|f_| & |{ lv_uuid }|.

        ls_deep-dbaction          = <fs_group>-dbaction.
        ls_deep-pracontract       = <fs_group>-pracontract.
        ls_deep-measurementpoint  = <fs_group>-measurementpoint.
        ls_deep-well              = <fs_group>-well.
        ls_deep-wellcompletion    = <fs_group>-wellcompletion.
        ls_deep-pramaterial       = <fs_group>-pramaterial.
        ls_deep-effectivefromdate = <fs_group>-effectivefromdate.
        ls_deep-effectivetodate   = <fs_group>-effectivetodate.
        ls_deep-enduser           = lv_enduser.
        ls_deep-fileid            = lv_uuid.

**********************************************************************************


        ls_item-enduser                       = lv_enduser.
        ls_item-fileid                        = lv_fileid.
***********************************************************************************
        ls_item-pracontractitem               = <fs_group>-pracontract.
        ls_item-dbactionitem                  = <fs_group>-dbactionitem.
        ls_item-marketingtype                 = <fs_group>-marketingtype.
        ls_item-deductionreimbursementtype    = <fs_group>-deductionreimbursementtype.
        ls_item-deductionreimbursementpercent = <fs_group>-deductionreimbursementpercent.
        ls_item-pravolumebasiscode            = <fs_group>-pravolumebasiscode.
        ls_item-deductionreimbursementrateamt = <fs_group>-deductionreimbursementrateamt.
        ls_item-currency                      = <fs_group>-currency.
        ls_item-praddctdfixedamount           = <fs_group>-praddctdfixedamount.
        ls_item-amountisrecoupedflag          = <fs_group>-amountisrecoupedflag.
        ls_item-methodtablecode               = <fs_group>-methodtablecode.
        ls_item-companycode                   = <fs_group>-companycode.
        ls_item-creditplantventure            = <fs_group>-creditplantventure.
        ls_item-creditplantdivisionofinterest = <fs_group>-creditplantdivisionofinterest.
        APPEND ls_item TO ls_deep-itemdetails.
      ENDLOOP.
      APPEND ls_deep TO lt_deep.
      CLEAR: ls_deep.
    ENDLOOP.


****************************************************************

*         TRY.
*         DATA(lv_uuid) = cl_system_uuid=>create_uuid_x16_static( ).
*         CATCH CX_UUID_ERROR.
*         ENDTRY.
*         DATA(lv_hdr_cid) = |h_| & |{ lv_uuid }|.
*         DATA(lv_itm_cid) = |i_| & |{ lv_uuid }|.
*         DATA(lv_fileid)  = |f_| & |{ lv_uuid }|.
*         DATA(lv_enduser) = cl_abap_context_info=>get_user_technical_name( ).

    DATA: lv_num TYPE i VALUE IS INITIAL.
*   LOOP AT lt_excel_data INTO DATA(ls_excel_data).
    LOOP AT lt_deep INTO DATA(ls_excel_data).
*         DATA(lv_hdr_cid) = |h_| & |{ lv_uuid }|.
*         DATA(lv_itm_cid) = |i_| & |{ lv_uuid }|.
*         DATA(lv_fileid)  = |f_| & |{ lv_uuid }|.
*         DATA(lv_enduser) = cl_abap_context_info=>get_user_technical_name( ).
      lv_createdat = cl_abap_context_info=>get_system_time( ).
      IF ls_excel_data-dbaction = 'C'.
*   lt_item = CORRESPONDING #( ls_excel_data-itemdetails ).
        APPEND VALUE #( enduser = ls_excel_data-enduser
                        fileid  = lv_fileid "ls_excel_data-fileid
                        pracontract = ls_excel_data-pracontract
                        %cid_ref    = lv_hdr_cid
                      ) TO lt_item.
        lt_item[ 1 ]-%target = CORRESPONDING #( ls_excel_data-itemdetails MAPPING Pracontract = pracontractitem ).
        LOOP AT lt_item[ 1 ]-%target ASSIGNING FIELD-SYMBOL(<fs_target>).
*          lv_num += 1.
*          <fs_target>-%cid = |ciditm{ lv_num }|.
          <fs_target>-Fileid  = lv_fileid.
          <fs_target>-Itemuuid = <fs_target>-%cid = cl_system_uuid=>create_uuid_x16_static( ).
        ENDLOOP.
        MODIFY ENTITIES OF zr_mktuploadhdr IN LOCAL MODE
        ENTITY zr_mktuploadhdr
CREATE FROM VALUE #( ( %cid                                          = lv_hdr_cid
                               %key-Enduser                          = lv_enduser
                               %control-Enduser                      = if_abap_behv=>mk-on
                               %key-Fileid                           = lv_fileid
                               %control-Fileid                       = if_abap_behv=>mk-on
                               %key-Pracontract                      = ls_excel_data-pracontract
                               %control-Pracontract                  = if_abap_behv=>mk-on
                               dbaction                              = ls_excel_data-dbaction
                               %control-Dbaction                     = if_abap_behv=>mk-on
                               measurementpoint                      = ls_excel_data-measurementpoint
                               %control-Measurementpoint             = if_abap_behv=>mk-on
                               well                                  = ls_excel_data-well
                               %control-Well                         = if_abap_behv=>mk-on
                               wellcompletion                        = ls_excel_data-wellcompletion
                               %control-Wellcompletion               = if_abap_behv=>mk-on
                               pramaterial                           = ls_excel_data-pramaterial
                               %control-Pramaterial                  = if_abap_behv=>mk-on
                               effectivefromdate                     = ls_excel_data-effectivefromdate
                               %control-Effectivefromdate            = if_abap_behv=>mk-on
                               effectivetodate                       = ls_excel_data-effectivetodate
                               %control-Effectivetodate              = if_abap_behv=>mk-on
                               Createdat                             = lv_createdat
                               %control-Createdat                    = if_abap_behv=>mk-on
                               ) )
                           CREATE BY \_item
                           FIELDS ( Enduser Fileid Pracontract Marketingtype Deductionreimbursementtype
                                           Deductionreimbursementpercent Pravolumebasiscode Deductionreimbursementrateamt
                                           Currency Praddctdfixedamount Amountisrecoupedflag Methodtablecode Companycode
                                           Creditplantventure Creditplantdivisionofinterest
                                         )
                                         WITH lt_item
                           MAPPED DATA(lt_mapped)
                           REPORTED DATA(lt_reported)
                           FAILED DATA(lt_failed).
      ELSEIF ls_excel_data-dbaction = 'U'.
        APPEND VALUE #( enduser = ls_excel_data-enduser
                        fileid  = lv_fileid "ls_excel_data-fileid
                        pracontract = ls_excel_data-pracontract
                        %cid_ref    = lv_hdr_cid
                      ) TO lt_item.
        lt_item[ 1 ]-%target = CORRESPONDING #( ls_excel_data-itemdetails MAPPING Pracontract = pracontractitem ).
        LOOP AT lt_item[ 1 ]-%target ASSIGNING FIELD-SYMBOL(<fs_target_u>).
*          lv_num += 1.
*          <fs_target>-%cid = |ciditm{ lv_num }|.
          <fs_target_u>-Fileid  = lv_fileid.
          <fs_target_u>-Itemuuid = <fs_target_u>-%cid = cl_system_uuid=>create_uuid_x16_static( ).
        ENDLOOP.
        MODIFY ENTITIES OF zr_mktuploadhdr IN LOCAL MODE
        ENTITY zr_mktuploadhdr
CREATE FROM VALUE #( ( %cid                                           = lv_hdr_cid
                               %key-Enduser                          = lv_enduser
                               %control-Enduser                      = if_abap_behv=>mk-on
                               %key-Fileid                           = lv_fileid
                               %control-Fileid                       = if_abap_behv=>mk-on
                               %key-Pracontract                      = ls_excel_data-pracontract
                               %control-Pracontract                  = if_abap_behv=>mk-on
                               dbaction                              = ls_excel_data-dbaction
                               %control-Dbaction                     = if_abap_behv=>mk-on
                               measurementpoint                      = ls_excel_data-measurementpoint
                               %control-Measurementpoint             = if_abap_behv=>mk-on
                               well                                  = ls_excel_data-well
                               %control-Well                         = if_abap_behv=>mk-on
                               wellcompletion                        = ls_excel_data-wellcompletion
                               %control-Wellcompletion               = if_abap_behv=>mk-on
                               pramaterial                           = ls_excel_data-pramaterial
                               %control-Pramaterial                  = if_abap_behv=>mk-on
                               effectivefromdate                     = ls_excel_data-effectivefromdate
                               %control-Effectivefromdate            = if_abap_behv=>mk-on
                               effectivetodate                       = ls_excel_data-effectivetodate
                               %control-Effectivetodate              = if_abap_behv=>mk-on
                               Createdat                             = lv_createdat
                               %control-Createdat                    = if_abap_behv=>mk-on
                               ) )
                           CREATE BY \_item
                           FIELDS ( Enduser Fileid Pracontract Marketingtype Deductionreimbursementtype
                                           Deductionreimbursementpercent Pravolumebasiscode Deductionreimbursementrateamt
                                           Currency Praddctdfixedamount Amountisrecoupedflag Methodtablecode Companycode
                                           Creditplantventure Creditplantdivisionofinterest
                                         )
                                         WITH lt_item
                           MAPPED DATA(lt_mapped_u)
                           REPORTED DATA(lt_reported_u)
                           FAILED DATA(lt_failed_u).
      ELSEIF ls_excel_data-dbaction = 'D'.
        APPEND VALUE #( enduser = ls_excel_data-enduser
                        fileid  = lv_fileid "ls_excel_data-fileid
                        pracontract = ls_excel_data-pracontract
                        %cid_ref    = lv_hdr_cid
                      ) TO lt_item.
        lt_item[ 1 ]-%target = CORRESPONDING #( ls_excel_data-itemdetails MAPPING Pracontract = pracontractitem ).
        LOOP AT lt_item[ 1 ]-%target ASSIGNING FIELD-SYMBOL(<fs_target_d>).
*          lv_num += 1.
*          <fs_target>-%cid = |ciditm{ lv_num }|.
          <fs_target_d>-Fileid  = lv_fileid.
          <fs_target_d>-Itemuuid = <fs_target_d>-%cid = cl_system_uuid=>create_uuid_x16_static( ).
        ENDLOOP.
        MODIFY ENTITIES OF zr_mktuploadhdr IN LOCAL MODE
        ENTITY zr_mktuploadhdr
CREATE FROM VALUE #( ( %cid                                           = lv_hdr_cid
                               %key-Enduser                          = lv_enduser
                               %control-Enduser                      = if_abap_behv=>mk-on
                               %key-Fileid                           = lv_fileid
                               %control-Fileid                       = if_abap_behv=>mk-on
                               %key-Pracontract                      = ls_excel_data-pracontract
                               %control-Pracontract                  = if_abap_behv=>mk-on
                               dbaction                              = ls_excel_data-dbaction
                               %control-Dbaction                     = if_abap_behv=>mk-on
                               measurementpoint                      = ls_excel_data-measurementpoint
                               %control-Measurementpoint             = if_abap_behv=>mk-on
                               well                                  = ls_excel_data-well
                               %control-Well                         = if_abap_behv=>mk-on
                               wellcompletion                        = ls_excel_data-wellcompletion
                               %control-Wellcompletion               = if_abap_behv=>mk-on
                               pramaterial                           = ls_excel_data-pramaterial
                               %control-Pramaterial                  = if_abap_behv=>mk-on
                               effectivefromdate                     = ls_excel_data-effectivefromdate
                               %control-Effectivefromdate            = if_abap_behv=>mk-on
                               effectivetodate                       = ls_excel_data-effectivetodate
                               %control-Effectivetodate              = if_abap_behv=>mk-on
                               Createdat                             = lv_createdat
                               %control-Createdat                    = if_abap_behv=>mk-on
                               ) )
                           CREATE BY \_item
                           FIELDS ( Enduser Fileid Pracontract Marketingtype Deductionreimbursementtype
                                           Deductionreimbursementpercent Pravolumebasiscode Deductionreimbursementrateamt
                                           Currency Praddctdfixedamount Amountisrecoupedflag Methodtablecode Companycode
                                           Creditplantventure Creditplantdivisionofinterest
                                         )
                                         WITH lt_item
                           MAPPED DATA(lt_mapped_d)
                           REPORTED DATA(lt_reported_d)
                           FAILED DATA(lt_failed_d).

      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD clearStaging.
  ENDMETHOD.

  METHOD processRecords.
*  DATA: lo_client TYPE REF TO if_web_http_client,
*        lv_url    TYPE string.
*        lv_url = '/sap/opu/odata4/sap/api_pracontractmarketing/srvd_a2x/sap/pracontractmarketing/0001'.
*
*    cl_http_client=>create_by_url(
*      EXPORTING
*        url    = lv_url
*      IMPORTING
*        client = lo_client
*    ).
*
*    lo_client->request->set_method( if_http_request=>co_request_method_get ).
*    lo_client->request->set_header_field(
*      name  = 'Content-Type'
*      value = 'application/json'
*    ).
*
*    lo_client->send( ).
*    lo_client->receive( ).
*
*    rv_response = lo_client->response->get_cdata( ).
*
*    lo_client->close( ).
*READ ENTITIES OF zr_mktuploadhdr IN LOCAL MODE
*ENTITY zr_mktuploadhdr ALL FIELDS WITH CORRESPONDING #( keys )
*RESULT DATA(lt_header)
*ENTITY zr_mktuploadhdr BY \_item ALL FIELDS WITH CORRESPONDING #( keys )
*RESULT DATA(lt_item).
    TYPES: BEGIN OF lty_item,
***************************************************************
             enduser                       TYPE zr_mktuploadhdr-Enduser,
             fileid                        TYPE zr_mktuploadhdr-Fileid,
***************************************************************
             pracontractitem               TYPE zr_mktuploadhdr-Pracontract,
             dbactionitem                  TYPE zr_mktuploadhdr-Dbaction,
             marketingtype                 TYPE ze_mktuploaditm-Marketingtype,
             deductionreimbursementtype    TYPE ze_mktuploaditm-Deductionreimbursementtype,
             deductionreimbursementpercent TYPE ze_mktuploaditm-Deductionreimbursementpercent,
             pravolumebasiscode            TYPE ze_mktuploaditm-Pravolumebasiscode,
             deductionreimbursementrateamt TYPE ze_mktuploaditm-Deductionreimbursementrateamt,
             currency                      TYPE ze_mktuploaditm-Currency,
             praddctdfixedamount           TYPE ze_mktuploaditm-Praddctdfixedamount,
             amountisrecoupedflag          TYPE ze_mktuploaditm-Amountisrecoupedflag,
             methodtablecode               TYPE ze_mktuploaditm-Methodtablecode,
             companycode                   TYPE ze_mktuploaditm-Companycode,
             creditplantventure            TYPE ze_mktuploaditm-Creditplantventure,
             creditplantdivisionofinterest TYPE ze_mktuploaditm-Creditplantdivisionofinterest,
           END OF lty_item,

           ltty_item TYPE lty_item,

           BEGIN OF lty_deep,
*********************************************************************************************
             enduser           TYPE zr_mktuploadhdr-Enduser,
             fileid            TYPE zr_mktuploadhdr-Fileid,
*********************************************************************************************
             dbaction          TYPE zr_mktuploadhdr-Dbaction,
             pracontract       TYPE zr_mktuploadhdr-Pracontract,
             measurementpoint  TYPE zr_mktuploadhdr-Measurementpoint,
             well              TYPE zr_mktuploadhdr-Well,
             wellcompletion    TYPE zr_mktuploadhdr-Wellcompletion,
             pramaterial       TYPE zr_mktuploadhdr-Pramaterial,
             effectivefromdate TYPE zr_mktuploadhdr-Effectivefromdate,
             effectivetodate   TYPE zr_mktuploadhdr-Effectivetodate,
             itemdetails       TYPE TABLE OF ltty_item WITH DEFAULT KEY,
           END OF lty_deep.

    DATA: lt_deep TYPE STANDARD TABLE OF lty_deep,
          lt_item TYPE TABLE FOR CREATE zr_mktuploadhdr\_item,
          ls_deep TYPE lty_deep,
          ls_item TYPE lty_item.



    SELECT *
    FROM zdb_mktuploadhdr
    INTO TABLE @DATA(lt_mktuploadhdr).

    SELECT *
    FROM zdb_mktuploaditm
    INTO TABLE @DATA(lt_mktuploaditm).

    LOOP AT lt_mktuploadhdr INTO DATA(ls_mktuploadhdr).
    LOOP AT lt_mktuploaditm INTO DATA(ls_mktuploaditm) WHERE pracontract = ls_mktuploadhdr-pracontract.
        ls_deep-dbaction          = ls_mktuploadhdr-dbaction.
        ls_deep-pracontract       = ls_mktuploadhdr-pracontract.
        ls_deep-measurementpoint  = ls_mktuploadhdr-measurementpoint.
        ls_deep-well              = ls_mktuploadhdr-well.
        ls_deep-wellcompletion    = ls_mktuploadhdr-wellcompletion.
        ls_deep-pramaterial       = ls_mktuploadhdr-pramaterial.
        ls_deep-effectivefromdate = ls_mktuploadhdr-effectivefromdate.
        ls_deep-effectivetodate   = ls_mktuploadhdr-effectivetodate.
*        ls_deep-enduser           = lv_enduser.
*        ls_deep-fileid            = lv_uuid.

**********************************************************************************


*        ls_item-enduser                       = lv_enduser.
*        ls_item-fileid                        = lv_fileid.
***********************************************************************************
        ls_item-pracontractitem               = ls_mktuploaditm-pracontract.
*        ls_item-dbactionitem                  = ls_mktuploaditm-dbactionitem.
        ls_item-marketingtype                 = ls_mktuploaditm-marketingtype.
        ls_item-deductionreimbursementtype    = ls_mktuploaditm-deductionreimbursementtype.
        ls_item-deductionreimbursementpercent = ls_mktuploaditm-deductionreimbursementpercent.
        ls_item-pravolumebasiscode            = ls_mktuploaditm-pravolumebasiscode.
        ls_item-deductionreimbursementrateamt = ls_mktuploaditm-deductionreimbursementrateamt.
        ls_item-currency                      = ls_mktuploaditm-currency.
        ls_item-praddctdfixedamount           = ls_mktuploaditm-praddctdfixedamount.
        ls_item-amountisrecoupedflag          = ls_mktuploaditm-amountisrecoupedflag.
        ls_item-methodtablecode               = ls_mktuploaditm-methodtablecode.
        ls_item-companycode                   = ls_mktuploaditm-companycode.
        ls_item-creditplantventure            = ls_mktuploaditm-creditplantventure.
        ls_item-creditplantdivisionofinterest = ls_mktuploaditm-creditplantdivisionofinterest.
        APPEND ls_item TO ls_deep-itemdetails.
        APPEND ls_deep TO lt_deep.
        CLEAR: ls_deep.
    ENDLOOP.
    ENDLOOP.
    DATA: lv_num TYPE i VALUE IS INITIAL.
*   LOOP AT lt_excel_data INTO DATA(ls_excel_data).
    LOOP AT lt_deep INTO DATA(ls_excel_data).
*         DATA(lv_hdr_cid) = |h_| & |{ lv_uuid }|.
*         DATA(lv_itm_cid) = |i_| & |{ lv_uuid }|.
*         DATA(lv_fileid)  = |f_| & |{ lv_uuid }|.
*         DATA(lv_enduser) = cl_abap_context_info=>get_user_technical_name( ).
*      lv_createdat = cl_abap_context_info=>get_system_time( ).
       DATA(lv_hdr_cid) = cl_system_uuid=>create_uuid_x16_static( ).
*       lv_hdr_cid

      IF ls_excel_data-dbaction = 'C'.
*   lt_item = CORRESPONDING #( ls_excel_data-itemdetails ).
*        APPEND VALUE #( enduser = ls_excel_data-enduser
         APPEND VALUE #(
*                        fileid  = lv_fileid "ls_excel_data-fileid
                        pracontract = ls_excel_data-pracontract
                        %cid_ref    = lv_hdr_cid
                      ) TO lt_item.
        lt_item[ 1 ]-%target = CORRESPONDING #( ls_excel_data-itemdetails MAPPING Pracontract = pracontractitem ).
        LOOP AT lt_item[ 1 ]-%target ASSIGNING FIELD-SYMBOL(<fs_target>).
*          lv_num += 1.
*          <fs_target>-%cid = |ciditm{ lv_num }|.
*          <fs_target>-Fileid  = lv_fileid.
          <fs_target>-Itemuuid = <fs_target>-%cid = cl_system_uuid=>create_uuid_x16_static( ).
        ENDLOOP.
*        MODIFY ENTITIES OF r_pracontrmktgcostctrlhdrtp
*        ENTITY zr_mktuploadhdr
*CREATE FROM VALUE #( ( %cid                                          = lv_hdr_cid
*                               %key-Enduser                          = lv_enduser
*                               %control-Enduser                      = if_abap_behv=>mk-on
*                               %key-Fileid                           = lv_fileid
*                               %control-Fileid                       = if_abap_behv=>mk-on
*                               %key-Pracontract                      = ls_excel_data-pracontract
*                               %control-Pracontract                  = if_abap_behv=>mk-on
*                               dbaction                              = ls_excel_data-dbaction
*                               %control-Dbaction                     = if_abap_behv=>mk-on
*                               measurementpoint                      = ls_excel_data-measurementpoint
*                               %control-Measurementpoint             = if_abap_behv=>mk-on
*                               well                                  = ls_excel_data-well
*                               %control-Well                         = if_abap_behv=>mk-on
*                               wellcompletion                        = ls_excel_data-wellcompletion
*                               %control-Wellcompletion               = if_abap_behv=>mk-on
*                               pramaterial                           = ls_excel_data-pramaterial
*                               %control-Pramaterial                  = if_abap_behv=>mk-on
*                               effectivefromdate                     = ls_excel_data-effectivefromdate
*                               %control-Effectivefromdate            = if_abap_behv=>mk-on
*                               effectivetodate                       = ls_excel_data-effectivetodate
*                               %control-Effectivetodate              = if_abap_behv=>mk-on
*                               Createdat                             = lv_createdat
*                               %control-Createdat                    = if_abap_behv=>mk-on
*                               ) )
*                           CREATE BY \_item
*                           FIELDS ( Enduser Fileid Pracontract Marketingtype Deductionreimbursementtype
*                                           Deductionreimbursementpercent Pravolumebasiscode Deductionreimbursementrateamt
*                                           Currency Praddctdfixedamount Amountisrecoupedflag Methodtablecode Companycode
*                                           Creditplantventure Creditplantdivisionofinterest
*                                         )
*                                         WITH lt_item
*                           MAPPED DATA(lt_mapped)
*                           REPORTED DATA(lt_reported)
*                           FAILED DATA(lt_failed).
  ENDIF.
  ENDLOOP.
  ENDMETHOD.
ENDCLASS.
