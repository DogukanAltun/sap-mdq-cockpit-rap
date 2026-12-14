@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Geçersiz VKN/TCKN (Türkiye)'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_MDQ_CustTaxBadTR
  as select from ZI_MDQ_CustTaxTR
{
  key Customer,
  key BPTaxType,
      CustomerName,
      BPTaxNumber,
      TaxNumberLength
}
where TaxNumberLength <> 10
  and TaxNumberLength <> 11
