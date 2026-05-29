/* 
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
// call the tablesorter plugin

$(document).ready(function() { 
$('tr:nth-child(odd)').addClass('odd');                    
var $table = $('#my-table-sorter');   

$table
    .bind('filterInit', function () {
        // check that storage utility is loaded
        if ($.tablesorter.storage) {
            // get saved filters
            var f = $.tablesorter.storage(this, 'tablesorter-filters') || [];
            //f = f.replace(/[\[\]'"]+/g, ''); ok
            f = f.replace(/[\[\]\'"]+/g, '');
            f = f.replace(/[\[\]\'"]+/g, '');
            var g = f.split(",");
            var h=[];
            for (var i = 0; i < g.length; i++) { // segunda columna
                h.push(g[i].trim());
            }
            //var j = [ '', '', 'Koala', '' ]; 
            console.log("h: " + h + "TIPO: "+typeof(h)); // object          
            $.tablesorter.setFilters( $(this), h);
        }
    })
    .bind('filterEnd', function () {
        if ($.tablesorter.storage) {
            // save current filters
            var f = $.tablesorter.getFilters( $(this) );
            //alert(f.length); =4 
            $.tablesorter.storage(this, 'tablesorter-filters', f);
        }
    });    
// call the tablesorter plugin
$table
    // Initialize tablesorter
    // ***********************
    .tablesorter({
        theme: 'blue',
        widthFixed: true,
        widgets: ['filter', 'pager'],
        initialized: function(){
        	$('.wrapper').removeClass('loading');
        },
        widgetOptions: {
        // filter_anyMatch replaced! Instead use the filter_external option
        // Set to use a jQuery selector (or jQuery object) pointing to the
        // external filter (column specific or any match)
        filter_external : '.search',
        // add a default type search to the first name column
        filter_defaultFilter: { 1 : '~{query}' },            
        // ** NOTE: All default ajax options have been removed from this demo,
        // see the example-widget-pager-ajax demo for a full list of pager
        // options
        filter_saveFilters: true,

        // css class names that are added
        pager_css: {
          container   : 'tablesorter-pager',    // class added to make included pager.css file work
          errorRow    : 'tablesorter-errorRow', // error information row (don't include period at beginning); styled in theme file
          disabled    : 'disabled'              // class added to arrows @ extremes (i.e. prev/first arrows "disabled" on first page)
        },

        // jQuery selectors
        pager_selectors: {
          container   : '.pager',       // target the pager markup (wrapper)
          first       : '.first',       // go to first page arrow
          prev        : '.prev',        // previous page arrow
          next        : '.next',        // next page arrow
          last        : '.last',        // go to last page arrow
          gotoPage    : '.gotoPage',    // go to page selector - select dropdown that sets the current page
          pageDisplay : '.pagedisplay', // location of where the "output" is displayed
          pageSize    : '.pagesize'     // page size selector - select dropdown that sets the "size" option
        },

        // output default: '{page}/{totalPages}'
        // possible variables: {size}, {page}, {totalPages}, {filteredPages}, {startRow}, {endRow}, {filteredRows} and {totalRows}
        // also {page:input} & {startRow:input} will add a modifiable input in place of the value
        //pager_output: 'del {startRow} al {endRow} - Total {totalRows} filas', // '{page}/{totalPages}'
        pager_output: 'del&nbsp;{startRow} al&nbsp; {endRow} &nbsp; Total:&nbsp;{filteredRows}',

        // apply disabled classname to the pager arrows when the rows at either extreme is visible
        pager_updateArrows: true,

        // starting page of the pager (zero based index)
        pager_startPage: 0,

        // Reset pager to this page after filtering; set to desired page number
        // (zero-based index), or false to not change page at filter start
        pager_pageReset: 0,

        // Number of visible rows
        pager_size: 20,

        // f true, child rows will be counted towards the pager set size
        pager_countChildRows: false,

        // Save pager page & size if the storage script is loaded (requires $.tablesorter.storage in jquery.tablesorter.widgets.js)
        pager_savePages: true,

        // Saves tablesorter paging to custom key if defined. Key parameter name
        // used by the $.tablesorter.storage function. Useful if you have
        // multiple tables defined
        pager_storageKey: "tablesorter-pager",

        // if true, the table will remain the same height no matter how many records are displayed. The space is made up by an empty
        // table row set to a height to compensate; default is false
        pager_fixedHeight: true,

        // remove rows from the table to speed up the sort of large tables.
        // setting this to false, only hides the non-visible rows; needed if you plan to add/remove rows with the pager enabled.
        pager_removeRows: false // removing rows in larger tables speeds up the sort

      }
    })
    // bind to pager events
    // *********************
    .bind('pagerChange pagerComplete pagerInitialized pageMoved', function(e, c) {
      var p = c.pager, // NEW with the widget... it returns config, instead of config.pager
        msg = '"</span> event triggered, ' + (e.type === 'pagerChange' ? 'going to' : 'now on') +
        ' page <span class="typ">' + (p.page + 1) + '/' + p.totalPages + '</span>';
      $('#display')
        .append('<li><span class="str">"' + e.type + msg + '</li>')
        .find('li:first').remove();
    });

    // Destroy pager / Restore pager
    // **************
    $('button:contains(Destroy)').click(function() {
      // Exterminate, annhilate, destroy! http://www.youtube.com/watch?v=LOqn8FxuyFs
      var $t = $(this);
      if (/Destroy/.test( $t.text() )) {
        $table.trigger('destroyPager');
        $t.text('Restore Pager');
      } else {
        $('table').trigger('applyWidgetId', 'pager');
        $t.text('Destroy Pager');
      }
      return false;
    });

    // Disable / Enable
    // **************
    $('.toggle').click(function() {
      var mode = /Disable/.test( $(this).text() );
      // using disablePager or enablePager
      $table.trigger( (mode ? 'disable' : 'enable') + 'Pager');
      $(this).text( (mode ? 'Enable' : 'Disable') + 'Pager');
      return false;
    });
    $table.bind('pagerChange', function() {
      // pager automatically enables when table is sorted.
      $('.toggle').text('Disable Pager');
    });

    // clear storage (page & size)
    $('.clear-pager-data').click(function() {
      // clears user set page & size from local storage, so on page
      // reload the page & size resets to the original settings
      $.tablesorter.storage( $table, 'tablesorter-pager', '' );
    });

    // go to page 1 showing 20 rows
    $('.goto').click(function() {
      // triggering "pageAndSize" without parameters will reset the
      // pager to page 1 and the original set size (10 by default)
      // $('table').trigger('pageAndSize')
      $table.trigger('pageAndSize', [1, 20]);
    });
});

    
