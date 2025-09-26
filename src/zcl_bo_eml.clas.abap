CLASS zcl_bo_eml DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_bo_eml IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA :lt_create type table FOR CREATE zi_svbrk.
    data: lt_update TYPE table FOR update zi_svbrk.
    data:lt_delete TYPE table FOR delete zi_svbrk.

*    lt_create = VALUE #( ( %cid = '1'
*                           payer = '50'
*                           currency = 'INR'
*                           Amount = 500
*                           Billingdate = '20250101'
*                           %control = VALUE #( BillingDate = if_abap_behv=>mk-on
*                                            Currency = if_abap_behv=>mk-on
*                                            Amount = if_abap_behv=>mk-on
*                                            Payer = if_abap_behv=>mk-on )
*                           ) ).
*    MODIFY ENTITIES OF zi_svbrk
*       ENTITY Zi_Svbrk
*       CREATE from lt_create
*       MAPPED DATA(ls_mapped)
*       FAILED DATA(ls_failed)
*       REPORTED DATA(ls_reported).

    lt_delete = VALUE #( ( Documentnumber = '0000000002' ) ).
*                           %control = value #( Documentnumber = if_abap_behv=>mk-on ) ) )

    MODIFY ENTITIES OF zi_svbrk
      ENTITY zi_svbrk
      DELETE FROM lt_delete
      MAPPED data(ls_mapped)
      FAILED data(ls_failed)
      REPORTED data(ls_reported).

*    lt_update = VALUE #( ( Documentnumber = '2'
*                           payer = '30'
*                           %control = VALUE #( Documentnumber = if_abap_behv=>mk-off
*                                               Payer = if_abap_behv=>mk-on ) ) ).
*
*      MODIFY ENTITIES OF zi_svbrk
*              ENTITY zi_svbrk
*              UPDATE FIELDS ( payer )
*              WITH lt_update
*              MAPPED data(ls_mapped)
*              FAILED data(ls_failed)
*              REPORTED data(ls_reported).

       if ls_failed is INITIAL.
         commit ENTITIES.
       else.
         ROLLBACK ENTITIES.
       endif.
       out->write( lt_create ).

*  lt_delete = VALUE #( ( Documentnumber = '0000000003' ) )  .
  ENDMETHOD.
ENDCLASS.
