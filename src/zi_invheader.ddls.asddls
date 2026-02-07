@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Invoice Header Interface CDS View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_INVHEADER as select from zdb_invhdr
{
    key id                 as Id,
    supplierinvoicenumber  as Supplierinvoicenumber,
    sapinvoicenumber       as Sapinvoicenumber,
    reference              as Reference,
    suppliernumber         as Suppliernumber,
    documentdate           as Documentdate,
    companycode            as Companycode,
    postingdate            as Postingdate,
    @Semantics.amount.currencyCode: 'Documentcurrency'
    invoicegrossamount     as Invoicegrossamount,
    documentcurrency       as Documentcurrency,
    @Semantics.quantity.unitOfMeasure: 'Documentunit'
    invoicetotalquantity   as Invoicetotalquantity,
    documentunit           as Documentunit,
    duecalculationbasedate as Duecalculationbasedate,
    status                 as Status,
    lastchangedat          as Lastchangedat,
    locallastchangedat     as Locallastchangedat,
    confidence             as Confidence,
    flag                   as Flag,
    @Semantics.amount.currencyCode: 'Documentcurrency'
    total_amount           as Total_Amount
}
