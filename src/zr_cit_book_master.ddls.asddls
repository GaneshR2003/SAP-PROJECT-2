@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZCIT_BOOK_MASTER'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_CIT_BOOK_MASTER
  as select from ZCIT_BOOK_MASTER
{
  key book_id as BookID,
  title as Title,
  author as Author,
  category as Category,
  publisher as Publisher,
  pub_year as PubYear,
  isbn as Isbn,
  available_qty as AvailableQty,
  shelf_location as ShelfLocation,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
