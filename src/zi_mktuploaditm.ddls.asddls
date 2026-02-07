@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Marketing Cost Item Intf CDS View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_MKTUPLOADITM
  as select from zdb_mktuploaditm
{
  key enduser                       as Enduser,
  key fileid                        as Fileid,
  key itemuuid                      as Itemuuid,
  key pracontract                   as Pracontract,
      marketingtype                 as Marketingtype,
      deductionreimbursementtype    as Deductionreimbursementtype,
      deductionreimbursementpercent as Deductionreimbursementpercent,
      pravolumebasiscode            as Pravolumebasiscode,
      deductionreimbursementrateamt as Deductionreimbursementrateamt,
      currency                      as Currency,
      praddctdfixedamount           as Praddctdfixedamount,
      amountisrecoupedflag          as Amountisrecoupedflag,
      methodtablecode               as Methodtablecode,
      companycode                   as Companycode,
      creditplantventure            as Creditplantventure,
      creditplantdivisionofinterest as Creditplantdivisionofinterest
}
