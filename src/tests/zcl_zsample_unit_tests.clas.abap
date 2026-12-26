CLASS zcl_zsample_unit_tests DEFINITION PUBLIC FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    METHODS test_get_summary FOR TESTING.
    METHODS test_approve_order FOR TESTING RAISING zcx_zsample_error.
ENDCLASS.

CLASS zcl_zsample_unit_tests IMPLEMENTATION.
  METHOD test_get_summary.
    DATA(lo_cut) = NEW zcl_zsample_service( ).
    DATA(ls_sum) = lo_cut->zif_zsample_service~get_summary( iv_status = 'OPEN' ).
    cl_abap_unit_assert=>assert_equals( act = ls_sum-order_count exp = 2 ).
    cl_abap_unit_assert=>assert_equals( act = ls_sum-total_amount exp = 350 ).
  ENDMETHOD.

  METHOD test_approve_order.
    DATA(lo_cut) = NEW zcl_zsample_service( ).
    DATA(ls_ord) = lo_cut->zif_zsample_service~approve_order( iv_order_id = 'ORD-0001' ).
    cl_abap_unit_assert=>assert_equals( act = ls_ord-status exp = 'APPROVED' ).
  ENDMETHOD.
ENDCLASS.
