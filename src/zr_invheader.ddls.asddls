@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Invoice Header Root CDS View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_INVHEADER as select from ZI_INVHEADER
composition[0..*] of ZE_INVITEM as _item
{
     key Id,
     Supplierinvoicenumber,
     Sapinvoicenumber,
     Reference,
     Suppliernumber,
     Documentdate,
     Companycode,
     Postingdate,
     @Semantics.amount.currencyCode: 'Documentcurrency'
     Invoicegrossamount,
     Documentcurrency,
     @Semantics.quantity.unitOfMeasure: 'Documentunit'
     Invoicetotalquantity,
     Documentunit,
     Duecalculationbasedate,
     Status,
     Lastchangedat,
     Locallastchangedat,
     Confidence,
     Flag,
     @Semantics.amount.currencyCode: 'Documentcurrency'
     Total_Amount,
    _item
}
