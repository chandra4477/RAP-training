@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'billing document'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZKI_Billing_document1 as select from ZIK_header1
composition[1..*] of ZKI_Billing_CHILD1 as _item
{
    key DocumentNumber,
    BillingDate,
    @Semantics.amount.currencyCode: 'Currency'
    NetValue,
    Currency,
    Name,
    Country,
    _item // Make association public
}
