@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Tüm bulgular'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_MDQ_Finding
  as select from ZI_MDQ_CustNoTax
{
  key cast( 'C01' as abap.char(3) )                       as CheckId,
  key cast( Customer as abap.char(40) )                   as ObjectId,
      cast( 'Müşteri' as abap.char(20) )                  as ObjectType,
      cast( CustomerName as abap.char(80) )               as ObjectName,
      cast( 'Vergi numarası yok' as abap.char(100) )      as ProblemText
}
union all select from ZI_MDQ_CustTaxBadTR
{
  key cast( 'C02' as abap.char(3) )                       as CheckId,
  key cast( Customer as abap.char(40) )                   as ObjectId,
      cast( 'Müşteri' as abap.char(20) )                  as ObjectType,
      cast( CustomerName as abap.char(80) )               as ObjectName,
      cast( 'Geçersiz VKN/TCKN' as abap.char(100) )       as ProblemText
}
union all select from ZI_MDQ_SuppNoBank
{
  key cast( 'S01' as abap.char(3) )                       as CheckId,
  key cast( Supplier as abap.char(40) )                   as ObjectId,
      cast( 'Tedarikçi' as abap.char(20) )                as ObjectType,
      cast( SupplierName as abap.char(80) )               as ObjectName,
      cast( 'Banka bilgisi yok' as abap.char(100) )       as ProblemText
}
union all select from ZI_MDQ_ProdIncomplete
{
  key cast( 'P01' as abap.char(3) )                       as CheckId,
  key cast( Product as abap.char(40) )                    as ObjectId,
      cast( 'Malzeme' as abap.char(20) )                  as ObjectType,
      cast( ProductName as abap.char(80) )                as ObjectName,
      cast( 'Malzeme grubu eksik' as abap.char(100) )     as ProblemText
}
where ProductGroup = ''
union all select from ZI_MDQ_ProdIncomplete
{
  key cast( 'P02' as abap.char(3) )                       as CheckId,
  key cast( Product as abap.char(40) )                    as ObjectId,
      cast( 'Malzeme' as abap.char(20) )                  as ObjectType,
      cast( ProductName as abap.char(80) )                as ObjectName,
      cast( 'Temel ölçü birimi eksik' as abap.char(100) ) as ProblemText
}
where BaseUnit = ''
