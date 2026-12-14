CLASS lhc_Finding DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR Finding RESULT result.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Finding RESULT result.
    METHODS assignToMe FOR MODIFY
      IMPORTING keys FOR ACTION Finding~assignToMe RESULT result.
    METHODS markOutOfScope FOR MODIFY
      IMPORTING keys FOR ACTION Finding~markOutOfScope RESULT result.
    METHODS addNote FOR MODIFY
      IMPORTING keys FOR ACTION Finding~addNote RESULT result.
    METHODS validateNote FOR VALIDATE ON SAVE
      IMPORTING keys FOR Finding~validateNote.
ENDCLASS.

CLASS lhc_Finding IMPLEMENTATION.

  " Butonların hangi kayıtta aktif olacağı
  METHOD get_instance_features.
    READ ENTITIES OF zr_mdq_findtp IN LOCAL MODE
      ENTITY Finding FIELDS ( Status ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_find).

    result = VALUE #( FOR ls_find IN lt_find
      ( %tky = ls_find-%tky
        %action-assignToMe     = COND #( WHEN ls_find-Status = 'N'
                                         THEN if_abap_behv=>fc-o-enabled
                                         ELSE if_abap_behv=>fc-o-disabled )
        %action-markOutOfScope = COND #( WHEN ls_find-Status = 'N' OR ls_find-Status = 'I'
                                         THEN if_abap_behv=>fc-o-enabled
                                         ELSE if_abap_behv=>fc-o-disabled ) ) ).
  ENDMETHOD.

  " Yetki kontrolü: şimdilik herkes yetkili
  METHOD get_instance_authorizations.
  ENDMETHOD.

  " Üstlen: sorumlu = mevcut kullanıcı, durum = İnceleniyor
  METHOD assignToMe.
    MODIFY ENTITIES OF zr_mdq_findtp IN LOCAL MODE
      ENTITY Finding UPDATE FIELDS ( Status Responsible )
      WITH VALUE #( FOR ls_key IN keys
        ( %tky        = ls_key-%tky
          Status      = 'I'
          Responsible = cl_abap_context_info=>get_user_technical_name( ) ) ).

    READ ENTITIES OF zr_mdq_findtp IN LOCAL MODE
      ENTITY Finding ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_find).
    result = VALUE #( FOR ls_find IN lt_find ( %tky = ls_find-%tky %param = ls_find ) ).
  ENDMETHOD.

  " Kapsam dışı: not zorunlu
  METHOD markOutOfScope.
    LOOP AT keys INTO DATA(ls_key) WHERE %param-Note IS INITIAL.
      APPEND VALUE #( %tky = ls_key-%tky ) TO failed-finding.
      APPEND VALUE #( %tky = ls_key-%tky
                      %msg = new_message_with_text(
                               severity = if_abap_behv_message=>severity-error
                               text     = 'Kapsam dışı için not girmeniz gerekiyor.' ) )
             TO reported-finding.
    ENDLOOP.

    MODIFY ENTITIES OF zr_mdq_findtp IN LOCAL MODE
      ENTITY Finding UPDATE FIELDS ( Status Note ClosedAt )
      WITH VALUE #( FOR ls_ok IN keys WHERE ( %param-Note IS NOT INITIAL )
        ( %tky     = ls_ok-%tky
          Status   = 'X'
          Note     = ls_ok-%param-Note
          ClosedAt = utclong_current( ) ) ).

    READ ENTITIES OF zr_mdq_findtp IN LOCAL MODE
      ENTITY Finding ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_find).
    result = VALUE #( FOR ls_find IN lt_find ( %tky = ls_find-%tky %param = ls_find ) ).
  ENDMETHOD.

  " Not ekle
  METHOD addNote.
    MODIFY ENTITIES OF zr_mdq_findtp IN LOCAL MODE
      ENTITY Finding UPDATE FIELDS ( Note )
      WITH VALUE #( FOR ls_key IN keys
        ( %tky = ls_key-%tky
          Note = ls_key-%param-Note ) ).

    READ ENTITIES OF zr_mdq_findtp IN LOCAL MODE
      ENTITY Finding ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_find).
    result = VALUE #( FOR ls_find IN lt_find ( %tky = ls_find-%tky %param = ls_find ) ).
  ENDMETHOD.

  " Kaydetmeden önce: Kapsam dışı ise not zorunlu
  METHOD validateNote.
    READ ENTITIES OF zr_mdq_findtp IN LOCAL MODE
      ENTITY Finding FIELDS ( Status Note ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_find).

    LOOP AT lt_find INTO DATA(ls_find) WHERE Status = 'X' AND Note IS INITIAL.
      APPEND VALUE #( %tky = ls_find-%tky ) TO failed-finding.
      APPEND VALUE #( %tky = ls_find-%tky
                      %msg = new_message_with_text(
                               severity = if_abap_behv_message=>severity-error
                               text     = 'Kapsam dışı bulgularda not zorunludur.' )
                      %element-Note = if_abap_behv=>mk-on )
             TO reported-finding.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
