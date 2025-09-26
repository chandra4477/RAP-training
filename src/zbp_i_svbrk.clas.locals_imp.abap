CLASS lsc_zi_svbrk DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

ENDCLASS.

CLASS lsc_zi_svbrk IMPLEMENTATION.

  METHOD save_modified.
   if create is NOT INITIAL.
    data: lt_svbrk type STANDARD TABLE OF zsvbrk.
    SELECT max( vbeln ) FROM zsvbrk into @data(lv_vbeln).
    if  sy-subrc eq 0 and lv_vbeln is INITIAL.
    lv_vbeln = 1.
    ELSE.
    lv_vbeln += 1.
    endif.
*      lv_vbeln = { lv_vbeln = in }
       lv_vbeln = |{ lv_vbeln ALPHA = IN }|.
     lt_svbrk = CORRESPONDING #( create-zI_svbrk MAPPING FROM ENTITY ).
      lt_svbrk[ 1 ]-vbeln = lv_vbeln.
    INSERT zsvbrk from table @lt_svbrk.
   endif.
   if delete is NOT INITIAL.
    lt_svbrk = CORRESPONDING #( delete-zi_svbrk mapping from entity ).
    DELETE zsvbrk from table @lt_svbrk.
   endif.
   if update is NOT initial.
   READ ENTITIES OF zi_svbrk IN LOCAL MODE
   ENTITY zi_svbrk
   ALL FIELDS WITH CORRESPONDING #( update-zi_svbrk ) RESULT DATA(lt_result)
                                                      FAILED data(lt_fail).
   lt_svbrk = CORRESPONDING #( lt_result MAPPING FROM ENTITY ).
   UPDATE zsvbrk from table @lt_svbrk.
   endif.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_ZI_SVBRK DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_svbrk RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_svbrk RESULT result.
    METHODS checkpayer FOR VALIDATE ON SAVE
      IMPORTING keys FOR zi_svbrk~checkpayer.

ENDCLASS.

CLASS lhc_ZI_SVBRK IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD checkpayer.
    READ ENTITIES OF zi_svbrk IN LOCAL MODE
    ENTITY zi_svbrk
    ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(lt_result)
                                                FAILED data(lt_failed).
    LOOP AT lt_result ASSIGNING FIELD-SYMBOL(<ls_result>).
      APPEND VALUE #( %tky = <ls_result>-%tky ) to failed-zi_svbrk.
      APPEND VALUE #( %tky = <ls_result>-%tky
                      %create = if_abap_behv=>mk-on
                      %msg = me->new_message_with_text( text = 'Please enter a payer' ) )  TO reported-zi_svbrk.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
