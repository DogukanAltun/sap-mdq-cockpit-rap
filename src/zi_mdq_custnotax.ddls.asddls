@AbapCatalog.viewEnhancementCategory: [#NONE] 
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Vergi numarası olmayan müşteriler'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
} 
define view entity ZI_MDQ_CustNoTax
  as select from I_Customer as Cust
    left outer join I_Businesspartnertaxnumber as Tax
      on Tax.BusinessPartner = Cust.Customer
{
  key Cust.Customer,
      Cust.CustomerName,
      Cust.Country
}
where Tax.BusinessPartner is null
