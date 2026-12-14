CLASS zcl_mdq_sync DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_mdq_sync IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lt_stored TYPE SORTED TABLE OF zmdq_find WITH UNIQUE KEY check_id object_id.
    DATA lt_insert TYPE STANDARD TABLE OF zmdq_find WITH EMPTY KEY.
    DATA lt_update TYPE STANDARD TABLE OF zmdq_find WITH EMPTY KEY.
    DATA lv_ts     TYPE timestampl.

    DATA(lv_now) = utclong_current( ).
    GET TIME STAMP FIELD lv_ts.

    " Canlı bulgular
    SELECT FROM zi_mdq_finding
      FIELDS CheckId, ObjectId, ObjectType, ObjectName, ProblemText
      INTO TABLE @DATA(lt_current).
    SORT lt_current BY CheckId ObjectId.

    " Daha önce kaydedilmiş bulgular
    SELECT * FROM zmdq_find INTO TABLE @lt_stored.

    " 1) Canlı bulgular: yenileri ekle, mevcutları güncelle
    LOOP AT lt_current INTO DATA(ls_cur).
      READ TABLE lt_stored INTO DATA(ls_st)
           WITH TABLE KEY check_id = ls_cur-CheckId object_id = ls_cur-ObjectId.
      IF sy-subrc <> 0.
        APPEND VALUE #( check_id     = ls_cur-CheckId
                        object_id    = ls_cur-ObjectId
                        object_type  = ls_cur-ObjectType
                        object_name  = ls_cur-ObjectName
                        problem_text = ls_cur-ProblemText
                        status       = 'N'
                        first_seen   = lv_now
                        last_seen    = lv_now
                        last_changed_at       = lv_ts
                        local_last_changed_at = lv_ts ) TO lt_insert.
      ELSE.
        ls_st-last_seen   = lv_now.
        ls_st-object_name = ls_cur-ObjectName.
        IF ls_st-status = 'D'.            " Düzelmişti ama sorun geri geldi
          ls_st-status = 'N'.
          CLEAR ls_st-closed_at.
        ENDIF.
        ls_st-last_changed_at       = lv_ts.
        ls_st-local_last_changed_at = lv_ts.
        APPEND ls_st TO lt_update.
      ENDIF.
    ENDLOOP.

    " 2) Açık olup artık görünmeyen bulgular: düzeltilmiş say
    LOOP AT lt_stored INTO ls_st WHERE status = 'N' OR status = 'I'.
      READ TABLE lt_current TRANSPORTING NO FIELDS
           WITH KEY CheckId = ls_st-check_id ObjectId = ls_st-object_id BINARY SEARCH.
      IF sy-subrc <> 0.
        ls_st-status                = 'D'.
        ls_st-closed_at             = lv_now.
        ls_st-last_changed_at       = lv_ts.
        ls_st-local_last_changed_at = lv_ts.
        APPEND ls_st TO lt_update.
      ENDIF.
    ENDLOOP.

    INSERT zmdq_find FROM TABLE @lt_insert.
    UPDATE zmdq_find FROM TABLE @lt_update.

    out->write( |Yeni bulgu: { lines( lt_insert ) }, güncellenen: { lines( lt_update ) }| ).
  ENDMETHOD.
ENDCLASS.
