CLASS zcl_inv_aging DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_INV_AGING IMPLEMENTATION.


  METHOD if_rap_query_provider~select.

    IF io_request->is_data_requested( ).

      DATA: lt_response TYPE TABLE OF zc_inv_ageing,
            ls_response TYPE zc_inv_ageing.

      " Pagination parameters
      DATA(lv_top)  = io_request->get_paging( )->get_page_size( ).
      DATA(lv_skip) = io_request->get_paging( )->get_offset( ).

      " Handle invalid pagination inputs
      IF lv_top < 0.
        lv_top = 1.
      ENDIF.

      " Request info
      DATA(lt_clause) = io_request->get_filter( )->get_as_sql_string( ).
      DATA(lt_fields) = io_request->get_requested_elements( ).
      DATA(lt_sort)   = io_request->get_sort_elements( ).

      TRY.
          DATA(lt_filter_cond) = io_request->get_filter( )->get_as_ranges( ).
        CATCH cx_rap_query_filter_no_range INTO DATA(lx_no_sel_option).
      ENDTRY.

      " Filters
      DATA(lr_matnr) = VALUE #( lt_filter_cond[ name = 'MATERIAL' ]-range OPTIONAL ).
      DATA(lr_plant) = VALUE #( lt_filter_cond[ name = 'PLANT' ]-range OPTIONAL ).
      DATA(lr_sloc)  = VALUE #( lt_filter_cond[ name = 'STORLOCATION' ]-range OPTIONAL ).
      DATA(lr_batch) = VALUE #( lt_filter_cond[ name = 'BATCH' ]-range OPTIONAL ).
  DATA(lr_todate) = VALUE #( lt_filter_cond[ name = 'TODATE' ]-range OPTIONAL ).
      " ===============================
      "   MAIN DATA SELECTION SECTION
      " ===============================

    DATA : lv_todate TYPE budat.

IF lr_todate IS NOT INITIAL.
  lv_todate = lr_todate[ 1 ]-low.
ENDIF.

select *
from I_GoodsMovementType
into table @data(it_t).

sort it_t by GoodsMovementType.
delete ADJACENT DUPLICATES FROM it_t comparing GoodsMovementType.

DATA: lr_gmtype TYPE RANGE OF bwart.
lr_gmtype = VALUE #(
  FOR ls IN it_t
    ( sign = 'I'
      option = 'EQ'
      low = ls-GoodsMovementType ) ).

IF lv_todate IS INITIAL.
      SELECT *
        FROM zmm_invage_rep2
        WHERE product IN @lr_matnr
          AND plant IN @lr_plant
          AND storagelocation IN @lr_sloc
          AND batch IN @lr_batch
          AND inventoryquantity <> ''
          AND GoodsMovementType IN @lr_gmtype "( '101', '105' ,'561', '653' )
*          and LastPostingDate LE @lr_todate
        ORDER BY product, plant, storagelocation, batch
        INTO TABLE @DATA(it_rep2).
ELSE.

     SELECT *
        FROM zmm_invage_rep2
        WHERE product IN @lr_matnr
          AND plant IN @lr_plant
          AND storagelocation IN @lr_sloc
          AND batch IN @lr_batch
          AND inventoryquantity <> ''
          AND GoodsMovementType IN @lr_gmtype "( '101', '105' ,'561', '653' )
          and LastPostingDate LE @lv_todate
        ORDER BY product, plant, storagelocation, batch
        INTO TABLE @it_rep2.


ENDIF.

select MATLWRHSSTKQTYINMATLBASEUNIT, batch, STOCKVALUEINDISPLAYCURRENCY
from i_stockquantitycurrentvalue_2(
     p_displaycurrency = 'INR'
)  with PRIVILEGED ACCESS
for all entries in @it_rep2
where Batch = @it_rep2-Batch
and   VALUATIONAREATYPE = '1'
and   MATLWRHSSTKQTYINMATLBASEUNIT <> '0.000'
into table @data(it_quan).

select valuationclass from I_PRODUCTVALUATIONBASIC with PRIVILEGED ACCESS
for all entries in @it_rep2
where Product = @it_rep2-Product
and ValuationArea = @it_rep2-Plant
into table @data(it_date).

      SELECT  a~plant,
                    b~purchasingorganization
               FROM i_stockquantitycurrentvalue_2(
     p_displaycurrency = '*'
)  AS a
               INNER JOIN i_plantpurchasingorganization  AS b ON b~plant = a~plant
               FOR ALL ENTRIES IN @it_rep2
               WHERE a~plant = @it_rep2-plant
               INTO TABLE @DATA(it_plant).



      " ==================================
      "   BUILD RESPONSE TABLE
      " ==================================
      LOOP AT it_rep2 INTO DATA(wa_rep2).

        DATA(lv_days) = sy-datum - wa_rep2-lastpostingdate.
*DATA(lv_days) = sy-datum - wa_rep2-postingdate.

        CLEAR ls_response.
        ls_response-plant = wa_rep2-plant.
        SELECT SINGLE PURCHASINGORGANIZATION
                    FROM I_PlantPurchasingOrganization
                    WHERE Plant = @ls_response-plant
                    INTO @ls_response-bukrs.
*        ls_response-bukrs = it_plant[ plant = ls_response-plant ].
        ls_response-ProductGroupName = wa_rep2-ProductGroupName.
        ls_response-mvmt = wa_rep2-GoodsMovementType.

        ls_response-todate = wa_rep2-LastPostingDate.
*ls_response-todate = wa_rep2-PostingDate.

        ls_response-materialdescription = wa_rep2-productdescription.
        ls_response-material = wa_rep2-product.
        ls_response-storlocation = wa_rep2-storagelocation.
        ls_response-batch = wa_rep2-batch.
        ls_response-materialgroup = wa_rep2-productgroup.
*        ls_response-vendor = wa_rep2-vendor.
        ls_response-uom = wa_rep2-baseunit.

        IF lv_days >= 0 AND lv_days <= 30.
          ls_response-days_0_30 = wa_rep2-inventoryquantity.
        ELSEIF lv_days >= 31 AND lv_days <= 60.
          ls_response-days_31_60 = wa_rep2-inventoryquantity.
        ELSEIF lv_days >= 61 AND lv_days <= 90.
          ls_response-days_61_90 = wa_rep2-inventoryquantity.
        ELSEIF lv_days >= 91 AND lv_days <= 120.
          ls_response-days_91_120 = wa_rep2-inventoryquantity.
        ELSEIF lv_days >= 121 AND lv_days <= 180.
          ls_response-days_121_180 = wa_rep2-inventoryquantity.
        ELSEIF lv_days >= 181 AND lv_days <= 360.
          ls_response-days_181_360 = wa_rep2-inventoryquantity.
        ELSEIF lv_days >= 361 AND lv_days <= 730.
          ls_response-days_361_730 = wa_rep2-inventoryquantity.
        ELSE.
          ls_response-days_over_730 = wa_rep2-inventoryquantity.
        ENDIF.

        ls_response-inventoryquantity = wa_rep2-inventoryquantity.
        ls_response-InventoryAmount = wa_rep2-InventoryAmount..

        APPEND ls_response TO lt_response.

      ENDLOOP.
      SORT lt_response BY Material Batch StorLocation Plant MaterialGroup.
      DELETE ADJACENT DUPLICATES FROM lt_response COMPARING Material Batch StorLocation Plant MaterialGroup.
      SORT lt_response BY todate ASCENDING.
      " ==================================
      "   PAGINATION SECTION (manual)
      " ==================================
      DATA lv_total_count TYPE int8.
      lv_total_count = lines( lt_response ).

      DATA lt_paged TYPE TABLE OF zc_inv_ageing.
      DATA lv_index TYPE i VALUE 0.

      LOOP AT lt_response INTO DATA(ls_row).
        lv_index = lv_index + 1.
        IF lv_index > lv_skip AND lv_index <= lv_skip + lv_top.
          APPEND ls_row TO lt_paged.
        ENDIF.
      ENDLOOP.

      " Set results
      io_response->set_total_number_of_records( lv_total_count ).
      io_response->set_data( lt_paged ).

    ENDIF.

  ENDMETHOD.
ENDCLASS.
