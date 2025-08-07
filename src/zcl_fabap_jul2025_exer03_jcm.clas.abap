CLASS zcl_fabap_jul2025_exer03_jcm DEFINITION
                                   PUBLIC
                                   ABSTRACT
                                   CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS constructor
      IMPORTING
        i_name       TYPE string
        i_id         TYPE string
        i_basesalary TYPE decfloat16.
    METHODS calcular_salario
      RETURNING VALUE(r_salario) TYPE decfloat16.

    METHODS exibir_dados
      RETURNING VALUE(r_dados) TYPE string.



  PROTECTED SECTION.

    DATA gv_name TYPE string.                "Nome
    DATA gv_id TYPE string.                  "ID
    DATA gv_basesalary TYPE decfloat16.      "Salario base

  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER03_JCM IMPLEMENTATION.


  METHOD calcular_salario.
    r_salario = gv_basesalary.
  ENDMETHOD.


  METHOD constructor.

    gv_name = i_name.
    gv_id = i_id.
    gv_basesalary = i_basesalary.

  ENDMETHOD.                    "constructor


  METHOD exibir_dados.
    r_dados = |ID: { gv_id } Name: { gv_name } Salário Base: { gv_basesalary } |.
  ENDMETHOD.
ENDCLASS.
