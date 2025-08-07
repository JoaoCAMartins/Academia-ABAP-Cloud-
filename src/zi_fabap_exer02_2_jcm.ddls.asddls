@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View Exercicio 2'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_FABAP_EXER02_2_JCM as select from /dmo/connection as Connection
    inner join /dmo/carrier as Carrier on Connection.carrier_id = Carrier.carrier_id
{
   key Connection.carrier_id as CarrierId,
       Carrier.name as CarrierName,
       count( distinct Connection.connection_id  ) as ConnectionCount,
       max ( Connection.distance ) as MaxDistance
}
group by 
    Connection.carrier_id,
    Carrier.name

    
