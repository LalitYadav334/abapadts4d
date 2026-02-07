@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Marketing Cost Header Proj CDS View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_MKTUPLOADHDR
  provider contract transactional_query
  as projection on ZR_MKTUPLOADHDR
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
      /* Associations */
      _item : redirected to composition child ZC_MKTUPLOADITM
}
