CLASS zcl_zsample_service DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zsample_service.
ENDCLASS.

CLASS zcl_zsample_service IMPLEMENTATION.
  METHOD zif_zsample_service~get_summary.
    SELECT * FROM zsample_orders
      WHERE status = @iv_status
      INTO TABLE @DATA(lt_orders).

    rs_summary = VALUE zts_zsample_summary(
      status       = iv_status
      order_count  = lines( lt_orders )
      total_amount = REDUCE i( INIT s = 0 FOR o IN lt_orders NEXT s = s + o-amount ) ).
  ENDMETHOD.

  METHOD zif_zsample_service~approve_order.
    SELECT SINGLE * FROM zsample_orders
      WHERE order_id = @iv_order_id
      INTO @rs_order.

    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zsample_error( iv_message = |Order { iv_order_id } not found.| ).
    ENDIF.

    rs_order-status = 'APPROVED'.
    MODIFY zsample_orders FROM @rs_order.
  ENDMETHOD.
ENDCLASS.
