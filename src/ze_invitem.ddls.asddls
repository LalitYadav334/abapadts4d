@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Invoice Item Entity CDS View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZE_INVITEM as select from ZI_INVITEM
association to parent ZR_INVHEADER as _header on $projection.Id = _header.Id
{
    key Id,
    key Supplierinvoiceitem,
    Sapinvoicenumber,
    Purchaseorder,
    Purchaseorderitem,
    @Semantics.amount.currencyCode: 'Amtcurrency'
    Itemamount,
    Amtcurrency,
    @Semantics.quantity.unitOfMeasure: 'Qtyunit'
    Itmquantity,
    Qtyunit,
    Lastchangedat,
    Locallastchangedat,
    _header
}
