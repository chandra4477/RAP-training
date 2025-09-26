@AbapCatalog.sqlViewName: 'ZSQL_FUNCTIONS'

define view ZCDS_Functions as select
from /dmo/connection
{ key carrier_id,
  key connection_id,
  @Semantics.quantity.unitOfMeasure: 'distance_unit'
 unit_conversion( quantity => distance ,
                 source_unit => distance_unit,
                 target_unit => cast ('KM' as abap.unit) ) as
                  distance ,
  @Semantics.unitOfMeasure: true
    cast('KM' as abap.unit)  as distance_unit
                   
                   

}
