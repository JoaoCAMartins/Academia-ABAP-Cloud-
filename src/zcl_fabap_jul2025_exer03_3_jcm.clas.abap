CLASS zcl_fabap_jul2025_exer03_3_jcm DEFINITION
  PUBLIC
  INHERITING FROM   zcl_fabap_jul2025_exer03_jcm
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS CONSTRUCTOR
        IMPORTING
            i_id TYPE string
            i_name TYPE string
            i_basesalary TYPE decfloat16
            i_hours TYPE i.

    METHODS calcular_salario REDEFINITION.

  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA gv_hours TYPE i.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER03_3_JCM IMPLEMENTATION.


  METHOD calcular_salario.
    r_salario = gv_basesalary * gv_hours.
  ENDMETHOD.


  METHOD constructor.

    super->constructor( i_name = i_name i_id = i_id i_basesalary = i_basesalary ).

    gv_hours = i_hours.

  ENDMETHOD.
ENDCLASS.
