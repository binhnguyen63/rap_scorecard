@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZTBSCORE'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_TBSCORE
  as select from ZTB_SCORE
{
  key score_id as ScoreID,
  business_partner as BusinessPartner,
  supplier_name as SupplierName,
  country as Country,
  city as City,
  score as Score,
  risk_level as RiskLevel,
  notes as Notes,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt
}
