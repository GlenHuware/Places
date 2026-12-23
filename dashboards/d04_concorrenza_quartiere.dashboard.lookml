- dashboard: d04_concorrenza_quartiere
  title: "4. Concorrenza e quartiere"
  description: "Chi ho intorno?"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  filters:
  - name: "Formato"
    title: "Formato"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    model: voltaria_demo
    explore: negozi
    field: negozi.formato
    ui_config:
      type: tag_list
      display: popover
  - name: "Regione"
    title: "Regione"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    model: voltaria_demo
    explore: negozi
    field: negozi.regione
    ui_config:
      type: tag_list
      display: popover
  - name: "Negozio"
    title: "Negozio"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    model: voltaria_demo
    explore: negozi
    field: negozi.nome
    ui_config:
      type: tag_list
      display: popover
  elements:
  - name: "t0"
    type: "text"
    title_text: ""
    body_text: "**Chi ho intorno?** Concorrenti = negozi di elettronica operativi entro 1 km, da **Places Insights dal vivo**. Solo conteggi e medie. I negozi con zero o pochissimi concorrenti non hanno il dato, per la soglia minima di Places."
    row: 0
    col: 0
    width: 24
    height: 2
  - name: "Concorrenti medi entro 1 km"
    title: "Concorrenti medi entro 1 km"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["places_concorrenza.concorrenti"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 0
    width: 4
    height: 3
  - name: "Rating medio dei concorrenti"
    title: "Rating medio dei concorrenti"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["places_concorrenza.rating_concorrenti"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 4
    width: 4
    height: 3
  - name: "Recensioni medie per concorrente"
    title: "Recensioni medie per concorrente"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["places_concorrenza.recensioni_concorrenti"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 8
    width: 4
    height: 3
  - name: "Aperti la domenica"
    title: "Aperti la domenica"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["places_concorrenza.quota_domenica"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Quota sui concorrenti con orari pubblicati"
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 12
    width: 4
    height: 3
  - name: "Rating da 4,5 in su"
    title: "Rating da 4,5 in su"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["places_concorrenza.quota_rating_alto"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 16
    width: 4
    height: 3
  - name: "Parcheggio gratuito dichiarato"
    title: "Parcheggio gratuito dichiarato"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["places_concorrenza.quota_parcheggio"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Valore minimo: pochi luoghi dichiarano il parcheggio"
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 2
    col: 20
    width: 4
    height: 3
  - name: "Mappa: concorrenti entro 1 km"
    title: "Mappa: concorrenti entro 1 km"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_google_map"
    fields: ["negozi.posizione_mappa", "negozi.nome", "places_concorrenza.concorrenti"]
    sorts: ["places_concorrenza.concorrenti desc"]
    map_plot_mode: "points"
    heatmap_gridlines: false
    map_tile_provider: "light"
    map_position: "custom"
    map_latitude: 42.2
    map_longitude: 12.6
    map_zoom: 6
    map_marker_type: "circle"
    map_marker_icon_name: "default"
    map_marker_radius_mode: "fixed"
    map_marker_units: "pixels"
    map_marker_radius_fixed: 7
    map_marker_color_mode: "value"
    map_value_colors: ["#fbd3bd", "#a63a05"]
    show_legend: true
    show_view_names: false
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 5
    col: 0
    width: 12
    height: 11
  - name: "Più concorrenti, meno vendite?"
    title: "Più concorrenti, meno vendite?"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_scatter"
    fields: ["negozi.nome", "places_concorrenza.concorrenti", "negozi.scostamento_pct"]
    filters: {"places_concorrenza.presente": "yes", "negozi.negozio_nuovo": "no"}
    sorts: ["places_concorrenza.concorrenti"]
    limit: 150
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: "Concorrenti entro 1 km (Places)"
    series_colors: {"negozi.scostamento_pct": "#257de0"}
    note_state: "collapsed"
    note_display: "hover"
    note_text: "In verticale lo scostamento dalle vendite attese: in alto chi resiste bene alla concorrenza"
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 5
    col: 12
    width: 12
    height: 11
  - name: "Quartiere per formato (entro 1 km)"
    title: "Quartiere per formato (entro 1 km)"
    model: "voltaria_demo"
    explore: "contesto_overture"
    type: "looker_grid"
    fields: ["negozi.formato", "places_contesto.pl_luoghi", "places_contesto.pl_concorrenti", "places_contesto.pl_complementari", "places_contesto.pl_ristoranti", "places_contesto.pl_parcheggi", "places_contesto.pl_rating_medio"]
    filters: {"contesto_overture.raggio": "1 km"}
    sorts: ["negozi.formato"]
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 16
    col: 0
    width: 24
    height: 5
  - name: "Negozi con più concorrenti che vendono bene"
    title: "Negozi con più concorrenti che vendono bene"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_grid"
    fields: ["negozi.nome", "negozi.formato", "places_concorrenza.concorrenti", "places_concorrenza.rating_concorrenti", "negozi.vendite_mq_reali", "negozi.scostamento_pct"]
    filters: {"negozi.sopra_attese": "yes", "places_concorrenza.presente": "yes"}
    sorts: ["places_concorrenza.concorrenti desc"]
    limit: 15
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 21
    col: 0
    width: 12
    height: 9
  - name: "Tutti i negozi: profilo dei concorrenti"
    title: "Tutti i negozi: profilo dei concorrenti"
    model: "voltaria_demo"
    explore: "negozi"
    type: "looker_grid"
    fields: ["negozi.nome", "places_concorrenza.concorrenti", "places_concorrenza.rating_concorrenti", "places_concorrenza.quota_domenica", "places_concorrenza.quota_rating_alto"]
    filters: {"places_concorrenza.presente": "yes"}
    sorts: ["places_concorrenza.concorrenti desc"]
    limit: 120
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    series_cell_visualizations: {"places_concorrenza.concorrenti": {"is_active": true, "palette": {"palette_id": "custom", "custom_colors": ["#cfe2f9", "#f47230"]}}}
    listen: {"Formato": "negozi.formato", "Regione": "negozi.regione", "Negozio": "negozi.nome"}
    row: 21
    col: 12
    width: 12
    height: 9
