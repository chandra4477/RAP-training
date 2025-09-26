@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'application for vbrk app'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_VBPK_APP as select from zi_vbrk
{
    key DocumentNumber,
    BillingDate,
    @Semantics.amount.currencyCode: 'Currency'
    NetValue,
    Currency,
    Payer
}
