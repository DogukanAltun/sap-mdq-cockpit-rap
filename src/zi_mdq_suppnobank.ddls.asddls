@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Banka bilgisi olmayan tedarikçiler'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_MDQ_SuppNoBank
  as select from I_Supplier as Supp
    left outer join I_BusinessPartnerBank as Bank
      on Bank.BusinessPartner = Supp.Supplier
{
  key Supp.Supplier,
      Supp.SupplierName,
      Supp.Country
}
where Bank.BusinessPartner is null
