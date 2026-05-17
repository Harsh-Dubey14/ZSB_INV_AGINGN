@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Inventory Aging Report'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zmm_invage_rep2 
as select from I_Product as a

    inner join I_ProductDescription as b
      on b.Product = a.Product
     and b.Language = 'E'
    inner join I_ProductGroupText_2  as d on d.ProductGroup = a.ProductGroup    
                                          and b.Language = 'E'   
    inner join I_StockQuantityCurrentValue_2(
        P_DisplayCurrency: 'INR'  -- mandatory parameter
      ) as stock
      on stock.Product = a.Product
     and stock.ValuationAreaType = '1'
    

    left outer join zmm_LATEST_POSTDATE as md
      on md.Material = stock.Product
     and md.Plant = stock.Plant
     and md.StorageLocation = stock.StorageLocation
     and md.Batch = stock.Batch


{
  key a.Product,
  key stock.Plant           as Plant,
  key stock.StorageLocation as StorageLocation,
  key stock.Batch           as Batch,
      stock.Supplier        as Vendor,
      a.ProductGroup,
      b.ProductDescription,
      stock.MaterialBaseUnit,
      a.BaseUnit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      stock.MatlWrhsStkQtyInMatlBaseUnit  as InventoryQuantity,
      stock.Currency,
      @Semantics.amount.currencyCode: 'Currency'
//      stock.StockValueInDisplayCurrency  as InventoryAmount,
     stock.StockValueInDisplayCurrency as InventoryAmount,
      md.LastPostingDate,
      d.ProductGroupName,
      md.GoodsMovementType
    
}
