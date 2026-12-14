@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Bulgu takibi (BO)'
define root view entity ZR_MDQ_FindTP
  as select from zmdq_find
{
  key check_id              as CheckId,
  key object_id             as ObjectId,
      object_type           as ObjectType,
      object_name           as ObjectName,
      problem_text          as ProblemText,
      status                as Status,
      cast( case status when 'N' then 'Yeni'
                        when 'I' then 'İnceleniyor'
                        when 'D' then 'Düzeltildi'
                        when 'X' then 'Kapsam dışı'
                        else '' end as abap.char(20) ) as StatusText,
      cast( case status when 'N' then 1
                        when 'I' then 2
                        when 'D' then 3
                        else 0 end as abap.int1 )      as StatusCriticality,
      responsible           as Responsible,
      note                  as Note,
      first_seen            as FirstSeen,
      last_seen             as LastSeen,
      closed_at             as ClosedAt,
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
