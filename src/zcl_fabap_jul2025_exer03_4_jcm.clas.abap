CLASS zcl_fabap_jul2025_exer03_4_jcm DEFINITION
                                     PUBLIC
                                     FINAL
                                     CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER03_4_JCM IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lt_funcionarios TYPE TABLE OF REF TO zcl_fabap_jul2025_exer03_jcm.

    DATA(o_integral) = NEW zcl_fabap_jul2025_exer03_2_jcm( i_name = 'Joaquim'
                                                           i_id = 'F011'
                                                           i_basesalary = '2000.00'
                                                           i_bonus = '400.00' ).
    DATA(o_horista) = NEW zcl_fabap_jul2025_exer03_3_jcm( i_name = 'Umbelina'
                                                          i_id = 'F020'
                                                          i_basesalary = '10.20'
                                                          i_hours = '8' ).

    APPEND o_integral TO lt_funcionarios.
    APPEND o_horista TO lt_funcionarios.

    LOOP AT lt_funcionarios INTO DATA(o_funcionario).
      out->write( o_funcionario->exibir_dados( ) ).
      out->write( |Calculo do Salario: { o_funcionario->calcular_salario( ) } | ).
    ENDLOOP.


  ENDMETHOD.
ENDCLASS.
