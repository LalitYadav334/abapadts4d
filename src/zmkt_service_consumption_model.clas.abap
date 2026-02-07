"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>com.sap.gateway.srvd_a2x.api_pracontractmarketing.v0001</em>
CLASS zmkt_service_consumption_model DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">Types for "OData Primitive Types"</p>
      BEGIN OF tys_types_for_prim_types,
        "! Used for primitive type CONTRACT_MARKETING_COST_CO
        contract_marketing_cost_co TYPE c LENGTH 12,
        "! Used for primitive type EFFECTIVE_FROM_DATE
        effective_from_date        TYPE datn,
        "! Used for primitive type EFFECTIVE_TO_DATE
        effective_to_date          TYPE datn,
        "! Used for primitive type MEASUREMENT_POINT
        measurement_point          TYPE c LENGTH 20,
        "! Used for primitive type PRACONTRACT
        pracontract                TYPE c LENGTH 10,
        "! Used for primitive type PRAMATERIAL
        pramaterial                TYPE c LENGTH 40,
        "! Used for primitive type WELL
        well                       TYPE c LENGTH 15,
        "! Used for primitive type WELL_COMPLETION
        well_completion            TYPE c LENGTH 5,
      END OF tys_types_for_prim_types.

    TYPES:
      "! <p class="shorttext synchronized">Types for primitive collection fields</p>
      BEGIN OF tys_types_for_prim_colls,
        "! additionalTargets
        "! Used for TYS_SAP_MESSAGE-ADDITIONAL_TARGETS
        additional_targets TYPE string,
      END OF tys_types_for_prim_colls.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of D_PRACONTR_MKTG_COST_DET_U</p>
      BEGIN OF tys_value_controls_1,
        "! EFFECTIVE_FROM_DATE
        effective_from_date TYPE /iwbep/v4_value_control,
        "! EFFECTIVE_TO_DATE
        effective_to_date   TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_1.

    TYPES:
      "! <p class="shorttext synchronized">D_PRAContrMktgCostDetUpdtP</p>
      BEGIN OF tys_d_pracontr_mktg_cost_det_u,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_1,
        "! PRAContract
        pracontract                TYPE c LENGTH 10,
        "! MeasurementPoint
        measurement_point          TYPE c LENGTH 20,
        "! Well
        well                       TYPE c LENGTH 15,
        "! WellCompletion
        well_completion            TYPE c LENGTH 5,
        "! PRAMaterial
        pramaterial                TYPE c LENGTH 40,
        "! EffectiveFromDate
        effective_from_date        TYPE datn,
        "! EffectiveToDate
        effective_to_date          TYPE datn,
        "! ContractMarketingCostControl
        contract_marketing_cost_co TYPE c LENGTH 12,
        "! MarketingType
        marketing_type             TYPE c LENGTH 2,
        "! DeductionReimbursementType
        deduction_reimbursement_ty TYPE c LENGTH 1,
        "! DeductionReimbursementPercent
        deduction_reimbursement_pe TYPE p LENGTH 3 DECIMALS 2,
        "! PRAVolumeBasisCode
        pravolume_basis_code       TYPE c LENGTH 1,
        "! DeductionReimbursementRateAmt
        deduction_reimbursement_ra TYPE p LENGTH 6 DECIMALS 7,
        "! Currency
        currency                   TYPE c LENGTH 3,
        "! PRADdctdFixedAmount
        praddctd_fixed_amount      TYPE decfloat16,
        "! AmountIsRecoupedFlag
        amount_is_recouped_flag    TYPE abap_bool,
        "! MethodTableCode
        method_table_code          TYPE c LENGTH 4,
        "! CompanyCode
        company_code               TYPE c LENGTH 4,
        "! CreditPlantVenture
        credit_plant_venture       TYPE c LENGTH 6,
        "! CreditPlantDivisionOfInterest
        credit_plant_division_of_i TYPE c LENGTH 5,
        "! PRADatabaseAction
        pradatabase_action         TYPE c LENGTH 1,
      END OF tys_d_pracontr_mktg_cost_det_u,
      "! <p class="shorttext synchronized">List of D_PRAContrMktgCostDetUpdtP</p>
      tyt_d_pracontr_mktg_cost_det_u TYPE STANDARD TABLE OF tys_d_pracontr_mktg_cost_det_u WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of SAP_MESSAGE</p>
      BEGIN OF tys_value_controls_2,
        "! TARGET
        target       TYPE /iwbep/v4_value_control,
        "! LONGTEXT_URL
        longtext_url TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_2.

    TYPES:
      "! <p class="shorttext synchronized">SAP__Message</p>
      BEGIN OF tys_sap_message,
        "! <em>Value Control Structure</em>
        value_controls     TYPE tys_value_controls_2,
        "! code
        code               TYPE string,
        "! message
        message            TYPE string,
        "! target
        target             TYPE string,
        "! additionalTargets
        additional_targets TYPE STANDARD TABLE OF tys_types_for_prim_colls-additional_targets WITH DEFAULT KEY,
        "! transition
        transition         TYPE abap_bool,
        "! numericSeverity
        numeric_severity   TYPE int1,
        "! longtextUrl
        longtext_url       TYPE string,
      END OF tys_sap_message,
      "! <p class="shorttext synchronized">List of SAP__Message</p>
      tyt_sap_message TYPE STANDARD TABLE OF tys_sap_message WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of UPDATE_WITH_PRAKEYS_RESULT</p>
      BEGIN OF tys_value_controls_3,
        "! EFFECTIVE_FROM_DATE
        effective_from_date TYPE /iwbep/v4_value_control,
        "! EFFECTIVE_TO_DATE
        effective_to_date   TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_3.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of CONTRACT_MARKETING_HEADER</p>
      BEGIN OF tys_value_controls_4,
        "! PRACREATION_DATE_TIME
        pracreation_date_time     TYPE /iwbep/v4_value_control,
        "! PRACONTR_MARKETING_DET_TP
        pracontr_marketing_det_tp TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_4.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of CONTRACT_MARKETING_DETAIL</p>
      BEGIN OF tys_value_controls_5,
        "! PRACREATION_DATE_TIME
        pracreation_date_time TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_5.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure</p>
      BEGIN OF tys_value_controls_6,
        "! EFFECTIVE_FROM_DATE
        effective_from_date TYPE /iwbep/v4_value_control,
        "! EFFECTIVE_TO_DATE
        effective_to_date   TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_6.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of action UpdateContractMarketingHeader</p>
      "! <em>with the internal name</em> UPDATE_CONTRACT_MARKETING
      BEGIN OF tys_parameters_1,
        "! PRAContract
        pracontract                TYPE c LENGTH 10,
        "! MeasurementPoint
        measurement_point          TYPE c LENGTH 20,
        "! Well
        well                       TYPE c LENGTH 15,
        "! WellCompletion
        well_completion            TYPE c LENGTH 5,
        "! PRAMaterial
        pramaterial                TYPE c LENGTH 40,
        "! EffectiveFromDate
        effective_from_date        TYPE datn,
        "! EffectiveToDate
        effective_to_date          TYPE datn,
        "! ContractMarketingCostControl
        contract_marketing_cost_co TYPE c LENGTH 12,
        "! _PRAContrMarketingDetTP
        pracontr_marketing_det_tp  TYPE tyt_d_pracontr_mktg_cost_det_u,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_6,
      END OF tys_parameters_1,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_1</p>
      tyt_parameters_1 TYPE STANDARD TABLE OF tys_parameters_1 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">UpdateWithPRAKeysResult_Type</p>
      BEGIN OF tys_update_with_prakeys_result,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_3,
        "! ContractMarketingCostControl
        contract_marketing_cost_co TYPE c LENGTH 12,
        "! EffectiveFromDate
        effective_from_date        TYPE datn,
        "! EffectiveToDate
        effective_to_date          TYPE datn,
        "! MarketingType
        marketing_type             TYPE c LENGTH 2,
        "! MeasurementPoint
        measurement_point          TYPE c LENGTH 20,
        "! PRAContract
        pracontract                TYPE c LENGTH 10,
        "! PRAMaterial
        pramaterial                TYPE c LENGTH 40,
        "! PRASystemMessageClass
        prasystem_message_class    TYPE c LENGTH 20,
        "! PRASystemMessageNumber
        prasystem_message_number   TYPE c LENGTH 3,
        "! PRASystemMessageText
        prasystem_message_text     TYPE string,
        "! PRASystemMessageType
        prasystem_message_type     TYPE c LENGTH 1,
        "! Well
        well                       TYPE c LENGTH 15,
        "! WellCompletion
        well_completion            TYPE c LENGTH 5,
      END OF tys_update_with_prakeys_result,
      "! <p class="shorttext synchronized">List of UpdateWithPRAKeysResult_Type</p>
      tyt_update_with_prakeys_result TYPE STANDARD TABLE OF tys_update_with_prakeys_result WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ContractMarketingDetail_Type</p>
      BEGIN OF tys_contract_marketing_detail,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_5,
        "! <em>Key property</em> PRAContract
        pracontract                TYPE c LENGTH 10,
        "! <em>Key property</em> MeasurementPoint
        measurement_point          TYPE c LENGTH 20,
        "! <em>Key property</em> Well
        well                       TYPE c LENGTH 15,
        "! <em>Key property</em> WellCompletion
        well_completion            TYPE c LENGTH 5,
        "! <em>Key property</em> PRAMaterial
        pramaterial                TYPE c LENGTH 40,
        "! <em>Key property</em> EffectiveFromDate
        effective_from_date        TYPE datn,
        "! <em>Key property</em> EffectiveToDate
        effective_to_date          TYPE datn,
        "! <em>Key property</em> ContractMarketingCostControl
        contract_marketing_cost_co TYPE c LENGTH 12,
        "! <em>Key property</em> MarketingType
        marketing_type             TYPE c LENGTH 2,
        "! DeductionReimbursementPercent
        deduction_reimbursement_pe TYPE p LENGTH 3 DECIMALS 2,
        "! DeductionReimbursementType
        deduction_reimbursement_ty TYPE c LENGTH 1,
        "! PRAVolumeBasisCode
        pravolume_basis_code       TYPE c LENGTH 1,
        "! DeductionReimbursementRateAmt
        deduction_reimbursement_ra TYPE p LENGTH 6 DECIMALS 7,
        "! Currency
        currency                   TYPE c LENGTH 3,
        "! PRADdctdFixedAmount
        praddctd_fixed_amount      TYPE decfloat16,
        "! AmountIsRecoupedFlag
        amount_is_recouped_flag    TYPE abap_bool,
        "! MethodTableCode
        method_table_code          TYPE c LENGTH 4,
        "! CompanyCode
        company_code               TYPE c LENGTH 4,
        "! CreditPlantVenture
        credit_plant_venture       TYPE c LENGTH 6,
        "! CreditPlantDivisionOfInterest
        credit_plant_division_of_i TYPE c LENGTH 5,
        "! CreatedByUser
        created_by_user            TYPE c LENGTH 12,
        "! PRACreationDateTime
        pracreation_date_time      TYPE timestamp,
      END OF tys_contract_marketing_detail,
      "! <p class="shorttext synchronized">List of ContractMarketingDetail_Type</p>
      tyt_contract_marketing_detail TYPE STANDARD TABLE OF tys_contract_marketing_detail WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ContractMarketingHeader_Type</p>
      BEGIN OF tys_contract_marketing_header,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_4,
        "! <em>Key property</em> PRAContract
        pracontract                TYPE c LENGTH 10,
        "! <em>Key property</em> MeasurementPoint
        measurement_point          TYPE c LENGTH 20,
        "! <em>Key property</em> Well
        well                       TYPE c LENGTH 15,
        "! <em>Key property</em> WellCompletion
        well_completion            TYPE c LENGTH 5,
        "! <em>Key property</em> PRAMaterial
        pramaterial                TYPE c LENGTH 40,
        "! <em>Key property</em> EffectiveFromDate
        effective_from_date        TYPE datn,
        "! <em>Key property</em> EffectiveToDate
        effective_to_date          TYPE datn,
        "! ContractMarketingCostControl
        contract_marketing_cost_co TYPE c LENGTH 12,
        "! CreatedByUser
        created_by_user            TYPE c LENGTH 12,
        "! PRACreationDateTime
        pracreation_date_time      TYPE timestamp,
        "! OriginTransaction
        origin_transaction         TYPE c LENGTH 32,
        "! SAP__Messages
        sap_messages               TYPE tyt_sap_message,
      END OF tys_contract_marketing_header,
      "! <p class="shorttext synchronized">List of ContractMarketingHeader_Type</p>
      tyt_contract_marketing_header TYPE STANDARD TABLE OF tys_contract_marketing_header WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      BEGIN OF gcs_entity_set,
        "! ContrMarketingDet
        "! <br/> Collection of type 'ContractMarketingDetail_Type'
        contr_marketing_det TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'CONTR_MARKETING_DET',
        "! ContrMarketingHdr
        "! <br/> Collection of type 'ContractMarketingHeader_Type'
        contr_marketing_hdr TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'CONTR_MARKETING_HDR',
      END OF gcs_entity_set .

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the bound actions</p>
      BEGIN OF gcs_bound_action,
        "! UpdateContractMarketingHeader
        "! <em>bound against collections of entity type</em> ContractMarketingHeader_Type
        "! <br/> See structure type {@link ..tys_parameters_1} for the parameters
        update_contract_marketing TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'UPDATE_CONTRACT_MARKETING',
      END OF gcs_bound_action.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for complex types</p>
      BEGIN OF gcs_complex_type,
        "! <p class="shorttext synchronized">Internal names for D_PRAContrMktgCostDetUpdtP</p>
        "! See also structure type {@link ..tys_d_pracontr_mktg_cost_det_u}
        BEGIN OF d_pracontr_mktg_cost_det_u,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF d_pracontr_mktg_cost_det_u,
        "! <p class="shorttext synchronized">Internal names for SAP__Message</p>
        "! See also structure type {@link ..tys_sap_message}
        BEGIN OF sap_message,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF sap_message,
        "! <p class="shorttext synchronized">Internal names for UpdateWithPRAKeysResult_Type</p>
        "! See also structure type {@link ..tys_update_with_prakeys_result}
        BEGIN OF update_with_prakeys_result,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF update_with_prakeys_result,
      END OF gcs_complex_type.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for entity types</p>
      BEGIN OF gcs_entity_type,
        "! <p class="shorttext synchronized">Internal names for ContractMarketingDetail_Type</p>
        "! See also structure type {@link ..tys_contract_marketing_detail}
        BEGIN OF contract_marketing_detail,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! _PRAContrMktgCostCtrlHdrTP
            pracontr_mktg_cost_ctrl_hd TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'PRACONTR_MKTG_COST_CTRL_HD',
          END OF navigation,
        END OF contract_marketing_detail,
        "! <p class="shorttext synchronized">Internal names for ContractMarketingHeader_Type</p>
        "! See also structure type {@link ..tys_contract_marketing_header}
        BEGIN OF contract_marketing_header,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! _PRAContrMarketingDetTP
            pracontr_marketing_det_tp TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'PRACONTR_MARKETING_DET_TP',
          END OF navigation,
        END OF contract_marketing_header,
      END OF gcs_entity_type.


    METHODS /iwbep/if_v4_mp_basic_pm~define REDEFINITION.


  PRIVATE SECTION.

    "! <p class="shorttext synchronized">Model</p>
    DATA mo_model TYPE REF TO /iwbep/if_v4_pm_model.


    "! <p class="shorttext synchronized">Define D_PRAContrMktgCostDetUpdtP</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_d_pracontr_mktg_cost_det_u RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define SAP__Message</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_sap_message RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define UpdateWithPRAKeysResult_Type</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_update_with_prakeys_result RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ContractMarketingDetail_Type</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_contract_marketing_detail RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ContractMarketingHeader_Type</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_contract_marketing_header RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define UpdateContractMarketingHeader</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_update_contract_marketing RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define all primitive types</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS define_primitive_types RAISING /iwbep/cx_gateway.

ENDCLASS.



CLASS ZMKT_SERVICE_CONSUMPTION_MODEL IMPLEMENTATION.


  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'com.sap.gateway.srvd_a2x.api_pracontractmarketing.v0001' ) ##NO_TEXT.

    def_d_pracontr_mktg_cost_det_u( ).
    def_sap_message( ).
    def_update_with_prakeys_result( ).
    def_contract_marketing_detail( ).
    def_contract_marketing_header( ).
    def_update_contract_marketing( ).
    define_primitive_types( ).

  ENDMETHOD.


  METHOD define_primitive_types.

    DATA lo_primitive_type TYPE REF TO /iwbep/if_v4_pm_prim_type.


    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONTRACT_MARKETING_COST_CO'
                            iv_element             = VALUE tys_types_for_prim_types-contract_marketing_cost_co( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'EFFECTIVE_FROM_DATE'
                            iv_element             = VALUE tys_types_for_prim_types-effective_from_date( ) ).
    lo_primitive_type->set_edm_type( 'Date' ) ##NO_TEXT.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'EFFECTIVE_TO_DATE'
                            iv_element             = VALUE tys_types_for_prim_types-effective_to_date( ) ).
    lo_primitive_type->set_edm_type( 'Date' ) ##NO_TEXT.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'MEASUREMENT_POINT'
                            iv_element             = VALUE tys_types_for_prim_types-measurement_point( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'PRACONTRACT'
                            iv_element             = VALUE tys_types_for_prim_types-pracontract( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'PRAMATERIAL'
                            iv_element             = VALUE tys_types_for_prim_types-pramaterial( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'WELL'
                            iv_element             = VALUE tys_types_for_prim_types-well( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'WELL_COMPLETION'
                            iv_element             = VALUE tys_types_for_prim_types-well_completion( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.

  ENDMETHOD.


  METHOD def_contract_marketing_detail.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'CONTRACT_MARKETING_DETAIL'
                                    is_structure              = VALUE tys_contract_marketing_detail( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ContractMarketingDetail_Type' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'CONTR_MARKETING_DET' ).
    lo_entity_set->set_edm_name( 'ContrMarketingDet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRACONTRACT' ).
    lo_primitive_property->set_edm_name( 'PRAContract' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MEASUREMENT_POINT' ).
    lo_primitive_property->set_edm_name( 'MeasurementPoint' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WELL' ).
    lo_primitive_property->set_edm_name( 'Well' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WELL_COMPLETION' ).
    lo_primitive_property->set_edm_name( 'WellCompletion' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 5 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRAMATERIAL' ).
    lo_primitive_property->set_edm_name( 'PRAMaterial' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EFFECTIVE_FROM_DATE' ).
    lo_primitive_property->set_edm_name( 'EffectiveFromDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EFFECTIVE_TO_DATE' ).
    lo_primitive_property->set_edm_name( 'EffectiveToDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_MARKETING_COST_CO' ).
    lo_primitive_property->set_edm_name( 'ContractMarketingCostControl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MARKETING_TYPE' ).
    lo_primitive_property->set_edm_name( 'MarketingType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DEDUCTION_REIMBURSEMENT_PE' ).
    lo_primitive_property->set_edm_name( 'DeductionReimbursementPercent' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 5 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DEDUCTION_REIMBURSEMENT_TY' ).
    lo_primitive_property->set_edm_name( 'DeductionReimbursementType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRAVOLUME_BASIS_CODE' ).
    lo_primitive_property->set_edm_name( 'PRAVolumeBasisCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DEDUCTION_REIMBURSEMENT_RA' ).
    lo_primitive_property->set_edm_name( 'DeductionReimbursementRateAmt' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 11 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 7 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CURRENCY' ).
    lo_primitive_property->set_edm_name( 'Currency' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRADDCTD_FIXED_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'PRADdctdFixedAmount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'AMOUNT_IS_RECOUPED_FLAG' ).
    lo_primitive_property->set_edm_name( 'AmountIsRecoupedFlag' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'METHOD_TABLE_CODE' ).
    lo_primitive_property->set_edm_name( 'MethodTableCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMPANY_CODE' ).
    lo_primitive_property->set_edm_name( 'CompanyCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREDIT_PLANT_VENTURE' ).
    lo_primitive_property->set_edm_name( 'CreditPlantVenture' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREDIT_PLANT_DIVISION_OF_I' ).
    lo_primitive_property->set_edm_name( 'CreditPlantDivisionOfInterest' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 5 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRACREATION_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'PRACreationDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'PRACONTR_MKTG_COST_CTRL_HD' ).
    lo_navigation_property->set_edm_name( '_PRAContrMktgCostCtrlHdrTP' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'CONTRACT_MARKETING_HEADER' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one ).

  ENDMETHOD.


  METHOD def_contract_marketing_header.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'CONTRACT_MARKETING_HEADER'
                                    is_structure              = VALUE tys_contract_marketing_header( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ContractMarketingHeader_Type' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'CONTR_MARKETING_HDR' ).
    lo_entity_set->set_edm_name( 'ContrMarketingHdr' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRACONTRACT' ).
    lo_primitive_property->set_edm_name( 'PRAContract' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MEASUREMENT_POINT' ).
    lo_primitive_property->set_edm_name( 'MeasurementPoint' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WELL' ).
    lo_primitive_property->set_edm_name( 'Well' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WELL_COMPLETION' ).
    lo_primitive_property->set_edm_name( 'WellCompletion' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 5 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRAMATERIAL' ).
    lo_primitive_property->set_edm_name( 'PRAMaterial' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EFFECTIVE_FROM_DATE' ).
    lo_primitive_property->set_edm_name( 'EffectiveFromDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EFFECTIVE_TO_DATE' ).
    lo_primitive_property->set_edm_name( 'EffectiveToDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_MARKETING_COST_CO' ).
    lo_primitive_property->set_edm_name( 'ContractMarketingCostControl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRACREATION_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'PRACreationDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORIGIN_TRANSACTION' ).
    lo_primitive_property->set_edm_name( 'OriginTransaction' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 32 ) ##NUMBER_OK.

    lo_complex_property = lo_entity_type->create_complex_property( 'SAP_MESSAGES' ).
    lo_complex_property->set_edm_name( 'SAP__Messages' ) ##NO_TEXT.
    lo_complex_property->set_complex_type( 'SAP_MESSAGE' ).
    lo_complex_property->set_is_collection( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'PRACONTR_MARKETING_DET_TP' ).
    lo_navigation_property->set_edm_name( '_PRAContrMarketingDetTP' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'CONTRACT_MARKETING_DETAIL' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

  ENDMETHOD.


  METHOD def_d_pracontr_mktg_cost_det_u.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'D_PRACONTR_MKTG_COST_DET_U'
                                    is_structure              = VALUE tys_d_pracontr_mktg_cost_det_u( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'D_PRAContrMktgCostDetUpdtP' ) ##NO_TEXT.
    lo_complex_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRACONTRACT' ).
    lo_primitive_property->set_edm_name( 'PRAContract' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MEASUREMENT_POINT' ).
    lo_primitive_property->set_edm_name( 'MeasurementPoint' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WELL' ).
    lo_primitive_property->set_edm_name( 'Well' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 15 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WELL_COMPLETION' ).
    lo_primitive_property->set_edm_name( 'WellCompletion' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 5 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRAMATERIAL' ).
    lo_primitive_property->set_edm_name( 'PRAMaterial' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EFFECTIVE_FROM_DATE' ).
    lo_primitive_property->set_edm_name( 'EffectiveFromDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EFFECTIVE_TO_DATE' ).
    lo_primitive_property->set_edm_name( 'EffectiveToDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONTRACT_MARKETING_COST_CO' ).
    lo_primitive_property->set_edm_name( 'ContractMarketingCostControl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MARKETING_TYPE' ).
    lo_primitive_property->set_edm_name( 'MarketingType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'DEDUCTION_REIMBURSEMENT_TY' ).
    lo_primitive_property->set_edm_name( 'DeductionReimbursementType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'DEDUCTION_REIMBURSEMENT_PE' ).
    lo_primitive_property->set_edm_name( 'DeductionReimbursementPercent' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 5 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRAVOLUME_BASIS_CODE' ).
    lo_primitive_property->set_edm_name( 'PRAVolumeBasisCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'DEDUCTION_REIMBURSEMENT_RA' ).
    lo_primitive_property->set_edm_name( 'DeductionReimbursementRateAmt' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 11 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 7 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CURRENCY' ).
    lo_primitive_property->set_edm_name( 'Currency' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRADDCTD_FIXED_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'PRADdctdFixedAmount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'AMOUNT_IS_RECOUPED_FLAG' ).
    lo_primitive_property->set_edm_name( 'AmountIsRecoupedFlag' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'METHOD_TABLE_CODE' ).
    lo_primitive_property->set_edm_name( 'MethodTableCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'COMPANY_CODE' ).
    lo_primitive_property->set_edm_name( 'CompanyCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CREDIT_PLANT_VENTURE' ).
    lo_primitive_property->set_edm_name( 'CreditPlantVenture' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CREDIT_PLANT_DIVISION_OF_I' ).
    lo_primitive_property->set_edm_name( 'CreditPlantDivisionOfInterest' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 5 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRADATABASE_ACTION' ).
    lo_primitive_property->set_edm_name( 'PRADatabaseAction' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_sap_message.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'SAP_MESSAGE'
                                    is_structure              = VALUE tys_sap_message( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'SAP__Message' ) ##NO_TEXT.
    lo_complex_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_primitive_property = lo_complex_type->get_primitive_property( 'CODE' ).
    lo_primitive_property->set_edm_name( 'code' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MESSAGE' ).
    lo_primitive_property->set_edm_name( 'message' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'TARGET' ).
    lo_primitive_property->set_edm_name( 'target' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ADDITIONAL_TARGETS' ).
    lo_primitive_property->set_edm_name( 'additionalTargets' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_is_collection( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'TRANSITION' ).
    lo_primitive_property->set_edm_name( 'transition' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'NUMERIC_SEVERITY' ).
    lo_primitive_property->set_edm_name( 'numericSeverity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Byte' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'LONGTEXT_URL' ).
    lo_primitive_property->set_edm_name( 'longtextUrl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

  ENDMETHOD.


  METHOD def_update_contract_marketing.

    DATA:
      lo_action        TYPE REF TO /iwbep/if_v4_pm_action,
      lo_action_import TYPE REF TO /iwbep/if_v4_pm_action_imp,
      lo_parameter     TYPE REF TO /iwbep/if_v4_pm_act_param,
      lo_return        TYPE REF TO /iwbep/if_v4_pm_act_return.


    lo_action = mo_model->create_action( 'UPDATE_CONTRACT_MARKETING' ).
    lo_action->set_edm_name( 'UpdateContractMarketingHeader' ) ##NO_TEXT.
    lo_action->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).

    " Name of the runtime structure that represents the parameters of this operation
    lo_action->/iwbep/if_v4_pm_ac_advanced~set_parameter_structure_info( VALUE tys_parameters_1( ) ).


    lo_parameter = lo_action->create_parameter( 'IT' ).
    lo_parameter->set_edm_name( '_it' ) ##NO_TEXT.
    lo_parameter->set_entity_type( 'CONTRACT_MARKETING_HEADER' ).
    lo_parameter->set_is_binding_parameter( ).
    lo_parameter->set_is_collection( ).

    lo_parameter = lo_action->create_parameter( 'PRACONTRACT' ).
    lo_parameter->set_edm_name( 'PRAContract' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'PRACONTRACT' ).

    lo_parameter = lo_action->create_parameter( 'MEASUREMENT_POINT' ).
    lo_parameter->set_edm_name( 'MeasurementPoint' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'MEASUREMENT_POINT' ).

    lo_parameter = lo_action->create_parameter( 'WELL' ).
    lo_parameter->set_edm_name( 'Well' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'WELL' ).

    lo_parameter = lo_action->create_parameter( 'WELL_COMPLETION' ).
    lo_parameter->set_edm_name( 'WellCompletion' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'WELL_COMPLETION' ).

    lo_parameter = lo_action->create_parameter( 'PRAMATERIAL' ).
    lo_parameter->set_edm_name( 'PRAMaterial' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'PRAMATERIAL' ).

    lo_parameter = lo_action->create_parameter( 'EFFECTIVE_FROM_DATE' ).
    lo_parameter->set_edm_name( 'EffectiveFromDate' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'EFFECTIVE_FROM_DATE' ).
    lo_parameter->create_vcs_value_control( ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_action->create_parameter( 'EFFECTIVE_TO_DATE' ).
    lo_parameter->set_edm_name( 'EffectiveToDate' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'EFFECTIVE_TO_DATE' ).
    lo_parameter->create_vcs_value_control( ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_action->create_parameter( 'CONTRACT_MARKETING_COST_CO' ).
    lo_parameter->set_edm_name( 'ContractMarketingCostControl' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONTRACT_MARKETING_COST_CO' ).

    lo_parameter = lo_action->create_parameter( 'PRACONTR_MARKETING_DET_TP' ).
    lo_parameter->set_edm_name( '_PRAContrMarketingDetTP' ) ##NO_TEXT.
    lo_parameter->set_complex_type( 'D_PRACONTR_MKTG_COST_DET_U' ).
    lo_parameter->set_is_collection( ).

    lo_return = lo_action->create_return( ).
    lo_return->set_complex_type( 'UPDATE_WITH_PRAKEYS_RESULT' ).
    lo_return->set_is_collection( ).

  ENDMETHOD.


  METHOD def_update_with_prakeys_result.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'UPDATE_WITH_PRAKEYS_RESULT'
                                    is_structure              = VALUE tys_update_with_prakeys_result( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'UpdateWithPRAKeysResult_Type' ) ##NO_TEXT.
    lo_complex_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONTRACT_MARKETING_COST_CO' ).
    lo_primitive_property->set_edm_name( 'ContractMarketingCostControl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EFFECTIVE_FROM_DATE' ).
    lo_primitive_property->set_edm_name( 'EffectiveFromDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EFFECTIVE_TO_DATE' ).
    lo_primitive_property->set_edm_name( 'EffectiveToDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MARKETING_TYPE' ).
    lo_primitive_property->set_edm_name( 'MarketingType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MEASUREMENT_POINT' ).
    lo_primitive_property->set_edm_name( 'MeasurementPoint' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRACONTRACT' ).
    lo_primitive_property->set_edm_name( 'PRAContract' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRAMATERIAL' ).
    lo_primitive_property->set_edm_name( 'PRAMaterial' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRASYSTEM_MESSAGE_CLASS' ).
    lo_primitive_property->set_edm_name( 'PRASystemMessageClass' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRASYSTEM_MESSAGE_NUMBER' ).
    lo_primitive_property->set_edm_name( 'PRASystemMessageNumber' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRASYSTEM_MESSAGE_TEXT' ).
    lo_primitive_property->set_edm_name( 'PRASystemMessageText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRASYSTEM_MESSAGE_TYPE' ).
    lo_primitive_property->set_edm_name( 'PRASystemMessageType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WELL' ).
    lo_primitive_property->set_edm_name( 'Well' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 15 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WELL_COMPLETION' ).
    lo_primitive_property->set_edm_name( 'WellCompletion' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 5 ) ##NUMBER_OK.

  ENDMETHOD.
ENDCLASS.
