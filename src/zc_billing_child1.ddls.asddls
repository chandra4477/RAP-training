@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Child projection'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_billing_CHild1 
as projection on ZKI_Billing_CHILD1
{
    key DocumentNumber,
    key Item,
    Material,
    Description,
    @Semantics.quantity.unitOfMeasure: 'Uom'
    Quantity,
    UoM,
    @Semantics.amount.currencyCode: 'Currency'
    NetValue,
    Currency,
    UoMText,
    /* Associations */
    _header : redirected to parent ZC_Billing_document1
}
