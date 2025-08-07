*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

* Classes Locais
** Classe Produto
CLASS lcl_produto DEFINITION
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        i_codigo TYPE string
        i_name   TYPE string
        i_price  TYPE decfloat16.

    CLASS-METHODS create_produt
      IMPORTING
                i_codigo         TYPE string
                i_name           TYPE string
                i_price          TYPE decfloat16
      RETURNING VALUE(r_produto) TYPE REF TO lcl_produto.

    METHODS adiciona_stock
      IMPORTING i_valor TYPE i.

    METHODS remove_stock
      IMPORTING i_valor        TYPE i
      RETURNING VALUE(r_check) TYPE abap_bool.


    METHODS calcular_total
      RETURNING VALUE(r_total) TYPE decfloat16.

    METHODS get_codigo RETURNING VALUE(r_codigo) TYPE string.
    METHODS get_name RETURNING VALUE(r_name) TYPE string.
    METHODS get_price RETURNING VALUE(r_price) TYPE decfloat16.
    METHODS get_quant RETURNING VALUE(r_quant) TYPE decfloat16.

  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA gv_codigo     TYPE string.
    DATA gv_name      TYPE string.
    DATA gv_price      TYPE decfloat16.
    DATA gv_quant TYPE i.

ENDCLASS.



CLASS lcl_produto IMPLEMENTATION.

  METHOD constructor.

    gv_codigo = i_codigo.
    gv_name = i_name.
    gv_price = i_price.

  ENDMETHOD.

  METHOD create_produt.

    r_produto = NEW #( i_codigo = i_codigo
                        i_name = i_name
                        i_price = i_price ).

  ENDMETHOD.

  METHOD adiciona_stock.

    gv_quant += i_valor.

  ENDMETHOD.

  METHOD remove_stock.

    IF i_valor <= gv_quant.
      gv_quant -= i_valor.
      r_check = abap_true.
    ELSE.
      r_check = abap_false.
    ENDIF.

  ENDMETHOD.

  METHOD calcular_total.

    r_total = gv_price * gv_quant.

  ENDMETHOD.

  METHOD get_codigo.

    r_codigo = gv_codigo.

  ENDMETHOD.

  METHOD get_name.

    r_name = gv_name.

  ENDMETHOD.

  METHOD get_price.

    r_price = gv_price.

  ENDMETHOD.

  METHOD get_quant.

    r_quant = gv_quant.

  ENDMETHOD.

ENDCLASS.
