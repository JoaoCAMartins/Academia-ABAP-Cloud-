CLASS zcl_fabap_jul2025_exer04_jcm DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER04_JCM IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Tabelas

* Estruturas

* Variáveis
    DATA o_produto TYPE REF TO lcl_produto.

**********************************************************************

    o_produto = lcl_produto=>create_produt( i_codigo = 'P011'
                                            i_name = 'KIT-KAT'
                                            i_price = '1.20' ).

    out->write( 'Produto:' ).
    out->write( 'Código: ' && |{ o_produto->get_codigo( ) }| ).
    out->write( 'Nome: '   && |{ o_produto->get_name( ) }| ).
    out->write( 'Preço: '  && |{ o_produto->get_price( ) }| ).

  ENDMETHOD.
ENDCLASS.
