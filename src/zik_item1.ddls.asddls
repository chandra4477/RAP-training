@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Item billing'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZIk_item1 as select from zi_vbrp
inner join zi_t006a on zi_vbrp.UoM = zi_t006a.UoM
{

   key zi_vbrp.DocumentNumber,
   key zi_vbrp.Item,
   zi_t006a.UoMText,
   zi_vbrp.Material,
   zi_vbrp.Description,
   @Semantics.quantity.unitOfMeasure: 'UoM'
   zi_vbrp.Quantity,
   zi_vbrp.UoM as UoM,
   @Semantics.amount.currencyCode: 'Currency'
   zi_vbrp.NetValue,
   zi_vbrp.Currency as Currency 
}
