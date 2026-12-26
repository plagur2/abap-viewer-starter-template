REPORT zrep_zsample_demo.

PARAMETERS p_status TYPE zde_zsample_status DEFAULT 'OPEN'.

START-OF-SELECTION.
  DATA(lo_svc) = NEW zcl_zsample_service( ).
  DATA(ls_sum) = lo_svc->zif_zsample_service~get_summary( iv_status = p_status ).
  WRITE: / 'Status:', ls_sum-status, 'Count:', ls_sum-order_count, 'Total:', ls_sum-total_amount.
