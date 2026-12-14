@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Kontrol başına bulgu sayısı'
define view entity ZI_MDQ_FindingCount
  as select from ZI_MDQ_Finding
{
  key CheckId,
      count( * ) as FindingCount
}
group by CheckId
