@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Marketing Cost Header Root CDS View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_MKTUPLOADHDR
  as select from ZI_MKTUPLOADHDR
  composition[0..*] of ZE_MKTUPLOADITM as _item
{
  key Enduser,
  key Fileid,
  key Pracontract,
      Dbaction,
      Measurementpoint,
      Well,
      Wellcompletion,
      Pramaterial,
      Effectivefromdate,
      Effectivetodate,
      Contractmarketingcostcontrol,
      Createdat,
      _item
}
