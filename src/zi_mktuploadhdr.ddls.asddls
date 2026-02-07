@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Marketing Cost Header Intf CDS View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_MKTUPLOADHDR
  as select from zdb_mktuploadhdr
{
  key enduser                      as Enduser,
  key fileid                       as Fileid,
  key pracontract                  as Pracontract,
      dbaction                     as Dbaction,
      measurementpoint             as Measurementpoint,
      well                         as Well,
      wellcompletion               as Wellcompletion,
      pramaterial                  as Pramaterial,
      effectivefromdate            as Effectivefromdate,
      effectivetodate              as Effectivetodate,
      contractmarketingcostcontrol as Contractmarketingcostcontrol,
      createdat                    as Createdat
}
