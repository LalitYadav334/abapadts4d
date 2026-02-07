@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Invoice Item Interface CDS View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_INVITEM as select from zdb_invitm
{
    key id                  as Id,
    key supplierinvoiceitem as Supplierinvoiceitem,
    sapinvoicenumber        as Sapinvoicenumber,
    purchaseorder           as Purchaseorder,
    purchaseorderitem       as Purchaseorderitem,
    @Semantics.amount.currencyCode: 'Amtcurrency'
    itemamount              as Itemamount,
    amtcurrency             as Amtcurrency,
    @Semantics.quantity.unitOfMeasure: 'Qtyunit'
    itmquantity             as Itmquantity,
    qtyunit                 as Qtyunit,
    lastchangedat           as Lastchangedat,
    locallastchangedat      as Locallastchangedat
}
