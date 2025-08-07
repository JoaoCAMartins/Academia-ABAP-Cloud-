CLASS zcl_fabap_jul2025_exer01_jcm DEFINITION
                                   PUBLIC
                                   FINAL
                                   CREATE PUBLIC.



  PUBLIC SECTION.
    METHODS CONSTRUCTOR
        IMPORTING
            i_codigo TYPE string
            i_prodname TYPE string
            i_price TYPE decfloat16.

    METHODS adicionar_stock
        IMPORTING
            i_quant TYPE i.
    METHODS remover_stock
    IMPORTING i_quant TYPE i
    EXCEPTIONS ex_quant_error.



    METHODS remover_stock2
    IMPORTING i_quant TYPE i
    RETURNING VALUE(rv_check) TYPE abap_bool.

    METHODS valor_total
        RETURNING VALUE(r_price) TYPE decfloat16.

    METHODS get_prodname
        RETURNING VALUE(r_prodname) TYPE string.
    METHODS get_codigo
        RETURNING VALUE(r_codigo) TYPE string.
    METHODS get_price
        RETURNING VALUE(r_price)  TYPE decfloat16.
    METHODS get_quant
        RETURNING VALUE(r_quant)  TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA gv_codigo TYPE string.              "Codigo do produto
    DATA gv_prodname TYPE string.            "Nome do produto
    DATA gv_price TYPE decfloat16.           "Preço
    DATA gv_quant TYPE i.                    "Quantidade em stoke Inicializado a 0

ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER01_JCM IMPLEMENTATION.


  METHOD adicionar_stock.
    gv_quant += i_quant.
  ENDMETHOD.                "Adicionar stock


  METHOD constructor.

    gv_codigo = i_codigo.
    gv_prodname = i_prodname.
    gv_price = i_price.
    gv_quant = 0.           "Inicializado a 0

  ENDMETHOD.                "Construtor


  METHOD get_codigo.
    r_codigo = gv_codigo.
  ENDMETHOD.                "get_codigo


  METHOD get_price.
    r_price = gv_price.
  ENDMETHOD.                "get_price


  METHOD get_prodname.
    r_prodname = gv_prodname.
  ENDMETHOD.                "get_prodname


  METHOD get_quant.
    r_quant = gv_quant.
  ENDMETHOD.                "get_quant


  METHOD remover_stock.
    if i_quant <= gv_quant.
        gv_quant = gv_quant - i_quant.
    else.
        MESSAGE s001(zfabap_jul2025_jcm) WITH i_quant
                                              gv_quant
        DISPLAY LIKE 'E'
        RAISING ex_quant_error.

    ENDIF.
  ENDMETHOD.            "


  METHOD remover_stock2.
    " Verifica se há Stock suficiente antes de remover
    IF i_quant <= gv_quant.
    " Stock suficiente, pode remover
      gv_quant = gv_quant - i_quant.
      rv_check = abap_true.
    ELSE.
      " Estoque insuficiente, operação falha
      rv_check = abap_false.
    ENDIF.
  ENDMETHOD.


  METHOD valor_total.
    r_price = gv_quant * gv_price.          "multiplicar o preço pela quantidade
  ENDMETHOD.                "valor_total
ENDCLASS.
