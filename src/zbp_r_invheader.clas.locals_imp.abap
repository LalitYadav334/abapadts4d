CLASS lhc_ZR_INVHEADER DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zr_invheader RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zr_invheader RESULT result.
    METHODS uploadexcel FOR MODIFY
      IMPORTING keys FOR ACTION zr_invheader~uploadexcel.




ENDCLASS.

CLASS lhc_ZR_INVHEADER IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.


  METHOD uploadExcel.
    TYPES: BEGIN OF lty_excel,
             id                     TYPE zr_invheader-Id,
             supplierinvoicenumber  TYPE zr_invheader-Supplierinvoicenumber,
             sapinvoicenumber       TYPE zr_invheader-Sapinvoicenumber,
             reference              TYPE zr_invheader-Reference,
             suppliernumber         TYPE zr_invheader-Suppliernumber,
             documentdate           TYPE zr_invheader-Documentdate,
             companycode            TYPE zr_invheader-Companycode,
             postingdate            TYPE zr_invheader-Postingdate,
             invoicegrossamount     TYPE zr_invheader-Invoicegrossamount,
             documentcurrency       TYPE zr_invheader-Documentcurrency,
             invoicetotalquantity   TYPE zr_invheader-Invoicetotalquantity,
             documentunit           TYPE zr_invheader-Documentunit,
             duecalculationbasedate TYPE zr_invheader-Duecalculationbasedate,
             status                 TYPE zr_invheader-Status,
             lastchangedat          TYPE zr_invheader-Lastchangedat,
             locallastchangedat     TYPE zr_invheader-Locallastchangedat,
             confidence             TYPE zr_invheader-Confidence,
             flag                   TYPE zr_invheader-Flag,
             total_amount           TYPE zr_invheader-Total_Amount,
             itemid                 TYPE ze_invitem-Id,
             supplierinvoiceitem    TYPE ze_invitem-Supplierinvoiceitem,
             sapinvoicenumberitem   TYPE ze_invitem-Sapinvoicenumber,
             purchaseorder          TYPE ze_invitem-Purchaseorder,
             purchaseorderitem      TYPE ze_invitem-Purchaseorderitem,
             itemamount             TYPE ze_invitem-Itemamount,
             amtcurrency            TYPE ze_invitem-Amtcurrency,
             itmquantity            TYPE ze_invitem-Itmquantity,
             qtyunit                TYPE ze_invitem-Qtyunit,
             lastchangedatitem      TYPE ze_invitem-Lastchangedat,
             locallastchangedatitem TYPE ze_invitem-Locallastchangedat,
           END OF   lty_excel.

    DATA: lt_excel_data    TYPE STANDARD TABLE OF lty_excel,
          lt_excel_create  TYPE TABLE FOR CREATE zr_invheader,
          ls_excel         TYPE lty_excel,
          lv_excel_content TYPE xstring.

          lv_excel_content = VALUE #( keys[ 1 ]-%param-_filestream-FileStream OPTIONAL ).
          DATA(lo_document) = xco_cp_xlsx=>document->for_file_content( lv_excel_content )->read_access( ).
          DATA(lo_worksheet) = lo_document->get_workbook( )->worksheet->at_position( iv_position = 1 ).
"Build Pattern to read header & item data
          DATA(lo_selection_header) = xco_cp_xlsx_selection=>pattern_builder->simple_from_to(
          )->from_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'A' )
          )->to_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'AD' )
          )->from_row( xco_cp_xlsx=>coordinate->for_numeric_value( 2 )
          )->get_pattern( ).

          lo_worksheet->select( lo_selection_header )->row_stream(
          )->operation->write_to( REF #( lt_excel_data )
          )->set_value_transformation( xco_cp_xlsx_read_access=>value_transformation->string_value
          )->execute( ).

         lt_excel_create = CORRESPONDING #( lt_excel_data ).

*         TRY.
*         DATA(lv_uuid) = cl_system_uuid=>create_uuid_x16_static( ).
*         CATCH CX_UUID_ERROR.
*         ENDTRY.
*         DATA(lv_hdr_cid) = |'hdr'| & |{ lv_uuid }|.
*         DATA(lv_itm_cid) = |'itm'| & |{ lv_uuid }|.


*         MODIFY ENTITIES OF zr_invheader IN LOCAL MODE
*         ENTITY zr_invheader
*         CREATE AUTO FILL CID FIELDS ( Id Supplierinvoicenumber Sapinvoicenumber Reference Suppliernumber Documentdate
*                                       Companycode Postingdate Invoicegrossamount Documentcurrency Invoicetotalquantity
*                                       Documentunit Duecalculationbasedate Status Lastchangedat Locallastchangedat Confidence
*                                       Flag Total_Amount
*                                     )
*          WITH lt_excel_create
*          MAPPED DATA(lt_mapped)
*          REPORTED DATA(lt_reported)
*          FAILED DATA(lt_failed).
LOOP AT lt_excel_data INTO DATA(ls_excel_data).
         TRY.
         DATA(lv_uuid) = cl_system_uuid=>create_uuid_x16_static( ).
         CATCH CX_UUID_ERROR.
         ENDTRY.
         DATA(lv_hdr_cid) = |'hdr'| & |{ lv_uuid }|.
         DATA(lv_itm_cid) = |'itm'| & |{ lv_uuid }|.

         MODIFY ENTITIES OF zr_invheader IN LOCAL MODE
         ENTITY zr_invheader
         CREATE FROM VALUE #( ( %cid                           = lv_hdr_cid
                                %key-Id                        = ls_excel_data-id
                                %control-Id                    = if_abap_behv=>mk-on
                                Supplierinvoicenumber          = ls_excel_data-supplierinvoicenumber
                                %control-Supplierinvoicenumber = if_abap_behv=>mk-on
                                Sapinvoicenumber               = ls_excel_data-sapinvoicenumber
                                %control-Sapinvoicenumber      = if_abap_behv=>mk-on
                                Reference                      = ls_excel_data-reference
                                %control-Reference             = if_abap_behv=>mk-on
                                Suppliernumber                 = ls_excel_data-suppliernumber
                                %control-Suppliernumber        = if_abap_behv=>mk-on
                                Documentdate                   = ls_excel_data-documentdate
                                %control-Documentdate          = if_abap_behv=>mk-on
                                Companycode                    = ls_excel_data-companycode
                                %control-Companycode           = if_abap_behv=>mk-on
                                Postingdate                    = ls_excel_data-postingdate
                                %control-Postingdate           = if_abap_behv=>mk-on
                                Invoicegrossamount             = ls_excel_data-invoicegrossamount
                                %control-Invoicegrossamount    = if_abap_behv=>mk-on
                                Documentcurrency               = ls_excel_data-documentcurrency
                                %control-Documentcurrency      = if_abap_behv=>mk-on
                                Invoicetotalquantity           = ls_excel_data-invoicetotalquantity
                                %control-Invoicetotalquantity  = if_abap_behv=>mk-on
                                Documentunit                   = ls_excel_data-documentunit
                                %control-Documentunit          = if_abap_behv=>mk-on
                                Duecalculationbasedate         = ls_excel_data-duecalculationbasedate
                                %control-Duecalculationbasedate = if_abap_behv=>mk-on
                                Status                          = ls_excel_data-status
                                %control-Status                 = if_abap_behv=>mk-on
                                Lastchangedat                   = ls_excel_data-lastchangedat
                                %control-Lastchangedat          = if_abap_behv=>mk-on
                                Locallastchangedat              = ls_excel_data-locallastchangedat
                                %control-Locallastchangedat     = if_abap_behv=>mk-on
                                Confidence                      = ls_excel_data-confidence
                                %control-Confidence             = if_abap_behv=>mk-on
                                Flag                            = ls_excel_data-flag
                                %control-Flag                   = if_abap_behv=>mk-on
                                Total_Amount                    = ls_excel_data-total_amount
                                %control-Total_Amount           = if_abap_behv=>mk-on
                            ) )
                CREATE BY \_item
                FROM VALUE #( ( %cid_ref = lv_hdr_cid
                                %target = VALUE #( ( %cid                         = lv_itm_cid
                                                     %data-Id                     = ls_excel_data-itemid
                                                     %control-Id                  = if_abap_behv=>mk-on
                                                     %data-Supplierinvoiceitem    = ls_excel_data-supplierinvoiceitem
                                                     %control-Supplierinvoiceitem = if_abap_behv=>mk-on
                                                     %data-Sapinvoicenumber       = ls_excel_data-sapinvoicenumberitem
                                                     %control-Sapinvoicenumber    = if_abap_behv=>mk-on
                                                     %data-Purchaseorder          = ls_excel_data-purchaseorder
                                                     %control-Purchaseorder       = if_abap_behv=>mk-on
                                                     %data-Purchaseorderitem      = ls_excel_data-purchaseorderitem
                                                     %control-Purchaseorderitem   = if_abap_behv=>mk-on
                                                     %data-Itemamount             = ls_excel_data-itemamount
                                                     %control-Itemamount          = if_abap_behv=>mk-on
                                                     %data-Amtcurrency            = ls_excel_data-amtcurrency
                                                     %control-Amtcurrency         = if_abap_behv=>mk-on
                                                     %data-Itmquantity            = ls_excel_data-itmquantity
                                                     %control-Itmquantity         = if_abap_behv=>mk-on
                                                     %data-Qtyunit                = ls_excel_data-qtyunit
                                                     %control-Qtyunit             = if_abap_behv=>mk-on
                                                     %data-Lastchangedat          = ls_excel_data-lastchangedatitem
                                                     %control-Lastchangedat       = if_abap_behv=>mk-on
                                                     %data-Locallastchangedat     = ls_excel_data-locallastchangedatitem
                                                     %control-Locallastchangedat  = if_abap_behv=>mk-on

                            ) )
                            ) )
                            MAPPED DATA(lt_mapped)
                            REPORTED DATA(lt_reported)
                            FAILED DATA(lt_failed).
ENDLOOP.

  ENDMETHOD.

ENDCLASS.
