CLASS zcl_fabap_jul2025_exer03_2_jcm DEFINITION
                                     PUBLIC
                                     INHERITING FROM zcl_fabap_jul2025_exer03_jcm
                                     FINAL
                                     CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS CONSTRUCTOR
        IMPORTING
            i_id TYPE string
            i_name TYPE string
            i_basesalary TYPE decfloat16
            i_bonus Type decfloat16
            .
     METHODS calcular_salario REDEFINITION.

  PROTECTED SECTION.

  PRIVATE SECTION.
    DATA gv_bonus TYPE decfloat16.

ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER03_2_JCM IMPLEMENTATION.


  METHOD calcular_salario.
    r_salario = gv_bonus + gv_basesalary.
  ENDMETHOD.


  METHOD constructor.

    super->constructor( i_name = i_name i_id = i_id i_basesalary = i_basesalary ).
    gv_bonus = i_bonus.

  ENDMETHOD.
ENDCLASS.
