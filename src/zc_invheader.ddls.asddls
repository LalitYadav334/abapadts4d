@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Invoice Header Consumption CDS View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_INVHEADER
provider contract transactional_query
as projection on ZR_INVHEADER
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
    /* Associations */
    _item: redirected to composition child ZC_INVITEM
}
