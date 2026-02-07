@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Marketing Cost Item Entity CDS View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZE_MKTUPLOADITM
  as select from ZI_MKTUPLOADITM
  association to parent ZR_MKTUPLOADHDR as _header on  $projection.Enduser     = _header.Enduser
                                                   and $projection.Fileid      = _header.Fileid
                                                   and $projection.Pracontract = _header.Pracontract

{
  key Enduser,
  key Fileid,
  key Itemuuid,
  key Pracontract,
      Marketingtype,
      Deductionreimbursementtype,
      Deductionreimbursementpercent,
      Pravolumebasiscode,
      Deductionreimbursementrateamt,
      Currency,
      Praddctdfixedamount,
      Amountisrecoupedflag,
      Methodtablecode,
      Companycode,
      Creditplantventure,
      Creditplantdivisionofinterest,
      _header
}
