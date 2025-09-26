@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'root billing document'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_Billing_document1 
provider contract transactional_query
as projection on ZKI_Billing_document1
{
    key DocumentNumber,
    BillingDate,
    @Semantics.amount.currencyCode: 'Currency'
    NetValue,
    Currency,
    Name,
    Country,
    /* Associations */
    _item : redirected to composition child ZC_billing_CHild1
}
