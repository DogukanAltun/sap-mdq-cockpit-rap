@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Kontrol özeti'
define view entity ZI_MDQ_CheckSummary
  as select from zmdq_check as Chk
    left outer join ZI_MDQ_FindingCount as Cnt
      on Cnt.CheckId = Chk.check_id
{
  key Chk.check_id                      as CheckId,
      Chk.object_type                   as ObjectType,
      Chk.problem_text                  as ProblemText,
      Chk.severity                      as Severity,
      cast( case Chk.severity when 'H' then 'Yüksek'
                              when 'M' then 'Orta'
            else '' end as abap.char(10) ) as SeverityText,
      Chk.fix_hint                      as FixHint,
      coalesce( Cnt.FindingCount, 0 )   as FindingCount,
      cast( case when Cnt.FindingCount is null then 3
                 when Chk.severity = 'H'       then 1
                 else 2
            end as abap.int1 )          as Criticality
}
