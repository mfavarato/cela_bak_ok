/* 
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
// call the tablesorter plugin
$(document).ready(function() { 
        //$("#my-table-sorter").stickyTableHeaders();
        // Initialize tablesorter
        // ***********************         
        $("#my-table-sorter").tablesorter({
        // hidden filter input/selects will resize the columns, so try to minimize the change
        widthFixed : false,
        showProcessing: true,
        headerTemplate: '{content}',
        // initialize zebra striping and filter widgets
        widgets: ["zebra", "numbering","filter","scroller"],
        ignoreCase: false,        
        widgetOptions: {           
            scroller_height: 300,
            scroller_fixedColumns: 2,
            scroller_rowHighlight: 'hover'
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
