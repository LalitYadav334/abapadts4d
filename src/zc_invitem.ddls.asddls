@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Invoice Item Consumption CDS View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_INVITEM as projection on ZE_INVITEM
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
    /* Associations */
    _header: redirected to parent ZC_INVHEADER
}
