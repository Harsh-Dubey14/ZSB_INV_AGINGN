@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Latest Poting date'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zmm_LATEST_POSTDATE 
as select from I_MaterialDocumentItem_2
{
  key Material,
  key Plant,
  key StorageLocation,
  key Batch,
     GoodsMovementType,
       CompanyCodeCurrency,

  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
     TotalGoodsMvtAmtInCCCrcy,
//  PostingDate  as LastPostingDate
  max( PostingDate ) as LastPostingDate
//PostingDate as LastPostingDate

}
group by Material, Plant, StorageLocation, Batch, GoodsMovementType,TotalGoodsMvtAmtInCCCrcy, CompanyCodeCurrency

