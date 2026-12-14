CLASS zcl_mdq_seed_checks DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_mdq_seed_checks IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lt_check TYPE STANDARD TABLE OF zmdq_check WITH EMPTY KEY.

    lt_check = VALUE #(
      ( check_id = 'C01' object_type = 'Müşteri'   severity = 'H'
        problem_text = 'Vergi numarası yok'
        fix_hint = 'İş ortağının Vergi Numaraları bölümüne VKN (10 hane) veya TCKN (11 hane) girin.' )
      ( check_id = 'C02' object_type = 'Müşteri'   severity = 'H'
        problem_text = 'Geçersiz VKN/TCKN'
        fix_hint = 'Vergi numarası 10 (VKN) veya 11 (TCKN) haneli olmalı. Müşteriden güncel bilgiyi alıp düzeltin.' )
      ( check_id = 'S01' object_type = 'Tedarikçi' severity = 'H'
        problem_text = 'Banka bilgisi yok'
        fix_hint = 'İş ortağının Ödeme İşlemleri bölümüne IBAN ve banka bilgisini girin.' )
      ( check_id = 'P01' object_type = 'Malzeme'   severity = 'M'
        problem_text = 'Malzeme grubu eksik'
        fix_hint = 'Malzeme ana verisinde Malzeme Grubu alanını doldurun.' )
      ( check_id = 'P02' object_type = 'Malzeme'   severity = 'M'
        problem_text = 'Temel ölçü birimi eksik'
        fix_hint = 'Malzeme ana verisinde Temel Ölçü Birimi alanını doldurun.' ) ).

    DELETE FROM zmdq_check.
    INSERT zmdq_check FROM TABLE @lt_check.
    out->write( |{ lines( lt_check ) } kontrol yüklendi.| ).
  ENDMETHOD.
ENDCLASS.
