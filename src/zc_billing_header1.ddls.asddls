@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing header'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_billing_header1 
provider contract transactional_query
as projection on ZIK_Billing_document1
{
    key DocumentNumber,
    BillingDate,
    @Semantics.amount.currencyCode: 'Currency'
    NetValue,
    Currency,
    Payer
}
