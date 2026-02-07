@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Marketing Cost Item Proj CDS View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_MKTUPLOADITM
  as projection on ZE_MKTUPLOADITM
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
      /* Associations */
      _header : redirected to parent ZC_MKTUPLOADHDR
}
