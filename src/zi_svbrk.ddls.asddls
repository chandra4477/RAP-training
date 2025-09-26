@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZI_SVBRK as select from zsvbrk
{
    key vbeln as Documentnumber,
    fkdat as Billingdate,
    @Semantics.amount.currencyCode: 'Currency'
    netwr as Amount,
    waerk as currency,
    kunrg as Payer
}
