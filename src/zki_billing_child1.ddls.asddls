@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'child item'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZKI_Billing_CHILD1 as select from zik_item1
association to parent zki_billing_document1 as _header
    on $projection.DocumentNumber = _header.DocumentNumber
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
    _header // Make association public
}
