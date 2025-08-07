CLASS zcl_fabap_jul2025_exextra_jcm DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXEXTRA_JCM IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    SELECT *
    FROM zi_fabap_exer01_jcm
    INTO TABLE @DATA(t_table1).

    out->write( t_table1 ).

    out->write( '======================EXERCICIO 2========================' ).

    SELECT *
    FROM zi_fabap_exer02_2_jcm
    INTO TABLE @DATA(t_table2).

    out->write( t_table2 ).

    out->write( '======================EXERCICIO 3========================' ).

    SELECT *
    FROM zi_fabap_exer03_jcm
    INTO TABLE @DATA(t_table3).

    out->write( t_table3 ).




  ENDMETHOD.
ENDCLASS.
