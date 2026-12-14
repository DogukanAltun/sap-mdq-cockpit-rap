@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Eksik bilgili malzemeler'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_MDQ_ProdIncomplete
  as select from I_Product as Prod
    left outer join I_ProductText as Txt
      on  Txt.Product  = Prod.Product
      and Txt.Language = $session.system_language
{
  key Prod.Product,
      Txt.ProductName,
      Prod.ProductType,
      Prod.ProductGroup,
      Prod.BaseUnit
}
where Prod.ProductGroup = ''
   or Prod.BaseUnit     = ''
