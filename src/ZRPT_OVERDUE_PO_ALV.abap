*&-----------------------------------------------------*
*& Report: ZRPT_OVERDUE_PO_ALV
*& Description: Overdue PO Tracker - ALV Report
*& Author: Khushi Verma | Havmor MM Portfolio
*&-----------------------------------------------------*

REPORT zrpt_overdue_po_alv.

TYPES: BEGIN OF ty_po,
  ebeln TYPE ekko-ebeln,
  lifnr TYPE ekko-lifnr,
  matnr TYPE ekpo-matnr,
  eindt TYPE eket-eindt,
  menge TYPE eket-menge,
  wemng TYPE eket-wemng,
  overdue_days TYPE i,
  status TYPE char10,
END OF ty_po.

DATA: lt_po     TYPE TABLE OF ty_po,
      ls_po     TYPE ty_po,
      lo_alv    TYPE REF TO cl_salv_table,
      lo_cols   TYPE REF TO cl_salv_columns_table,
      lo_col    TYPE REF TO cl_salv_column_table,
      lo_layout TYPE REF TO cl_salv_layout.

* Selection screen
SELECT-OPTIONS: s_ebeln FOR ekko-ebeln,
                s_lifnr FOR ekko-lifnr.

START-OF-SELECTION.

* Fetch overdue POs
  SELECT po~ebeln, po~lifnr,
         item~matnr,
         sch~eindt, sch~menge, sch~wemng
    INTO CORRESPONDING FIELDS OF TABLE @lt_po
    FROM ekko AS po
    INNER JOIN ekpo AS item
      ON po~ebeln = item~ebeln
    INNER JOIN eket AS sch
      ON item~ebeln = sch~ebeln
      AND item~ebelp = sch~ebelp
    WHERE po~ebeln IN @s_ebeln
      AND po~lifnr IN @s_lifnr
      AND po~loekz = ''
      AND item~loekz = ''
      AND sch~wemng < sch~menge
      AND sch~eindt < @sy-datum.

* Calculate overdue days and status
  LOOP AT lt_po INTO ls_po.
    ls_po-overdue_days = sy-datum - ls_po-eindt.
    CASE ls_po-overdue_days.
      WHEN 1 TO 7.
        ls_po-status = 'LOW'.
      WHEN 8 TO 30.
        ls_po-status = 'MEDIUM'.
      WHEN OTHERS.
        ls_po-status = 'HIGH'.
    ENDCASE.
    MODIFY lt_po FROM ls_po.
  ENDLOOP.

* Display ALV
  TRY.
    cl_salv_table=>factory(
      IMPORTING r_salv_table = lo_alv
      CHANGING  t_table      = lt_po ).

    lo_cols = lo_alv->get_columns( ).
    lo_cols->set_optimize( abap_true ).

    lo_alv->display( ).

  CATCH cx_salv_msg INTO DATA(lx_msg).
    MESSAGE lx_msg->get_text( ) TYPE 'E'.
  ENDTRY.
