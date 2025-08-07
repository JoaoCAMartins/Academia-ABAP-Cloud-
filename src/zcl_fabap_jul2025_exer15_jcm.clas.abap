CLASS zcl_fabap_jul2025_exer15_jcm DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_fabap_jul2025_exer15_jcm IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    TYPES: BEGIN OF ty_flight_data,
             carrier_id    TYPE /dmo/carrier_id,
             connection_id TYPE /dmo/connection_id,
             price         TYPE /dmo/flight_price,
             distance      TYPE /dmo/flight_distance,
           END OF ty_flight_data.

    DATA lt_flight_data TYPE SORTED TABLE OF ty_flight_data
     WITH NON-UNIQUE KEY carrier_id connection_id.

    SELECT voo~carrier_id,
           voo~connection_id,
           voo~price,
           connection~distance
        FROM /dmo/flight AS voo
        INNER JOIN /dmo/connection AS connection
            ON voo~carrier_id = connection~carrier_id
                AND voo~connection_id = connection~connection_id
                WHERE connection~distance >= '1000'
                AND voo~carrier_id = 'UA'
                INTO TABLE @lt_flight_data.

    LOOP AT lt_flight_data ASSIGNING FIELD-SYMBOL(<fs_voo>).
      <fs_voo>-price *= '1.10'.
##NO_TEXT      out->write( |Preço atualizado para { <fs_voo>-carrier_id }-{ <fs_voo>-connection_id }| ).

    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
