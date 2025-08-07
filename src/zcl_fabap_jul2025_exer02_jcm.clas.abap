CLASS zcl_fabap_jul2025_exer02_jcm DEFINITION
                                   PUBLIC
                                   FINAL
                                   CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER02_JCM IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Criaçao de um novo Produto
    DATA(lo_produto1) = NEW zcl_fabap_jul2025_exer01_jcm( i_codigo = 'P001'
                                                          i_prodname = 'Mars'
                                                          i_price = '1.20' ).
* Adicionar Stoke
    lo_produto1->adicionar_stock( 20 ).

* Info do Prod
    " Exibir informações do produto
    out->write( |Produto:        { lo_produto1->get_prodname( ) }| ).
    out->write( |Código:         { lo_produto1->get_codigo( ) }| ).
    out->write( |Preço unitário: { lo_produto1->get_price( ) }| ).
    out->write( |Stock atual:  { lo_produto1->get_quant( ) }| ).

* Remover Stoke Valido
    lo_produto1->remover_stock( 5 ).
    out->write( |Produto:        { lo_produto1->get_prodname( ) }| ).
    out->write( |Stock atual:  { lo_produto1->get_quant( ) }| ).

* Remover stoke Invalido
    lo_produto1->remover_stock( EXPORTING i_quant = 17
                                EXCEPTIONS ex_quant_error = 1
                                           OTHERS = 2
                                ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
        INTO DATA(v_mensagem).
      out->write( v_mensagem ).
    ELSE.
      out->write( |Produto:        { lo_produto1->get_prodname( ) }| ).
      out->write( |Stock atual:  { lo_produto1->get_quant( ) }| ).
    ENDIF.

* remover stock outra forma
    "sucesso
    DATA(lv_check) = lo_produto1->remover_stock2( 3 ).

    IF lv_check = abap_true.
      out->write( |Stock removido com sucesso!| ).
      out->write( |Novo Stock: { lo_produto1->get_quant( ) }| ).
    ELSE.
      out->write( |Stock insuficiente!| ).
    ENDIF.

    "Inssucesso
    lv_check = lo_produto1->remover_stock2( 20 ).

    IF lv_check = abap_true.
      out->write( |Stock removido com sucesso!| ).
      out->write( |Novo Stock: { lo_produto1->get_quant( ) }| ).
    ELSE.
      out->write( |Stock insuficiente!| ).
    ENDIF.




* valor total do stock

    DATA(lv_valor_total) = lo_produto1->valor_total( ).
    out->write( |Valor total em stock: { lv_valor_total }| ).



  ENDMETHOD.
ENDCLASS.
