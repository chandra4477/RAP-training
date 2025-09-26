@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Header data'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZIK_header1 as select from zi_vbrk 
 inner join zi_kna1 on zi_vbrk.Payer = zi_kna1.CustomerNumber
{
    key zi_vbrk.DocumentNumber,
    key zi_kna1.CustomerNumber,
    zi_vbrk.BillingDate,
    @Semantics.amount.currencyCode: 'Currency'
    zi_vbrk.NetValue,
    zi_vbrk.Currency,
    zi_vbrk.Payer,
    zi_kna1.Name,
    zi_kna1.Country
}
