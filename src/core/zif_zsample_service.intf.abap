INTERFACE zif_zsample_service PUBLIC.
  METHODS get_summary
    IMPORTING iv_status         TYPE zde_zsample_status
    RETURNING VALUE(rs_summary) TYPE zts_zsample_summary.

  METHODS approve_order
    IMPORTING iv_order_id     TYPE char10
    RETURNING VALUE(rs_order) TYPE zsample_orders
    RAISING   zcx_zsample_error.
ENDINTERFACE.
