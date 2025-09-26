@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing header'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZIK_Billing_document1 as select from zi_vbrk
{
    key DocumentNumber,
    BillingDate,
    @Semantics.amount.currencyCode: 'Currency'
    NetValue,
    Currency,
    Payer
}
