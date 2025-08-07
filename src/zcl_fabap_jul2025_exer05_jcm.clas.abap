CLASS zcl_fabap_jul2025_exer05_jcm DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_amdp_marker_hdb.

    TYPES tt_conn TYPE STANDARD TABLE OF zi_fabap_demo01_eat.

    CLASS-METHODS get_data AMDP OPTIONS CDS SESSION CLIENT DEPENDENT
      EXPORTING VALUE(et_data) TYPE tt_conn.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER05_JCM IMPLEMENTATION.


  METHOD get_data
    BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
    OPTIONS READ-ONLY USING zi_fabap_demo01_eat.

    et_data = select UPPER(Connection.carrierid)  as CarrierID,
                     Connection.carriername     as CarrierName,
                     Connection.connectionid  as ConnectionId,
                     Connection.airportfromid as AirportFromId,
                     Connection.airporttoid  as AirportToId,
                     Case when Connection.airportfromid = 'SFO'
                     THEN '080000'
                     Else Connection.departuretime
                     End as DepartureTime,
                     Connection.arrivaltime as ArrivalTime,
                     Connection.distance  as Distance,
                     Connection.distanceunit as DistanceUnit
               from zi_fabap_demo01_eat as Connection;

  ENDMETHOD.
ENDCLASS.
