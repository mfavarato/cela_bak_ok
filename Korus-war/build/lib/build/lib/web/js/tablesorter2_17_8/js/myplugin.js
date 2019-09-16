/* 
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
// call the tablesorter plugin
    $(document).ready(function() { 
        // Initialize tablesorter
        // ***********************         
        $("#my-table-sorter").tablesorter({
        theme: 'blue',   
        // hidden filter input/selects will resize the columns, so try to minimize the change
        widthFixed : true,
        // initialize zebra striping and filter widgets
        widgets: ["zebra", "numbering", "filter", "stickyHeaders"],
        ignoreCase: false,        
        widgetOptions: {
            stickyHeaders_attachTo: "#tableWrap",
            stickyHeaders_offset: 0,
            stickyHeaders_addResizeEvent: true,           
            filter_childRows : false,
            filter_childByColumn : false,
            filter_childWithSibs : true,
            filter_columnFilters : true,
            filter_columnAnyMatch: true,
            filter_cellFilter : '',
            filter_cssFilter : '', // or []
            filter_defaultFilter : {},
            filter_excludeFilter : {},
            filter_external : '',
            filter_filteredRow : 'filtered',
            filter_formatter : {},                  
            filter_functions : null,
            filter_hideEmpty : true,
            filter_hideFilters : false,
            filter_ignoreCase : true,
            filter_liveSearch : true,
            filter_onlyAvail : 'filter-onlyAvail',
            filter_placeholder : { search : '', select : '' },
            filter_reset : 'button.reset',
            filter_saveFilters : true,
            filter_searchDelay : 300,
            filter_searchFiltered: true,
            filter_selectSource  : null,
            filter_serversideFiltering : false,
            filter_startsWith : false,
            filter_useParsedData : false,
            filter_defaultAttrib : 'data-value',
            filter_selectSourceSeparator : '|'
        }
        })
        // assign the sortEnd event
        .bind('sortEnd', function() {            
                        $("#my-table-sorter tbody tr:visible").each(function(index){
                           $("td:first-child", $(this)).html(index+1);
                        });                    
        })
        .bind('filterEnd', function() {            
                        $("#my-table-sorter tbody tr:visible").each(function(index){
                           $("td:first-child", $(this)).html(index+1);
                        });                    
        });
        
    }); 
